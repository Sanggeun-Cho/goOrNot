#!/usr/bin/env bash
# 서버에 운영 스크립트를 설치한다. 여러 번 실행해도 된다. 앱을 재시작하지 않고 DB 도 건드리지 않는다.
# 사용법: 이 폴더에 galle-deploy.pub 을 함께 두고  sudo bash install.sh
set -euo pipefail
cd "$(dirname "$0")"

[ "$(id -u)" = 0 ] || { echo "sudo bash install.sh 로 실행하세요."; exit 1; }
[ -f /opt/galle/app.jar ] || { echo "/opt/galle/app.jar 이 없습니다. 앱이 있는 서버가 맞나요?"; exit 1; }
[ -f galle-deploy.pub ] || { echo "galle-deploy.pub 이 이 폴더에 없습니다."; exit 1; }
grep -Eq '^ssh-ed25519 [A-Za-z0-9+/=]+( [^"]*)?$' galle-deploy.pub && [ "$(grep -c . galle-deploy.pub)" = 1 ] \
  || { echo "galle-deploy.pub 이 ed25519 공개키 한 줄이 아닙니다."; exit 1; }
for c in docker mysqldump curl python3 flock; do command -v "$c" > /dev/null || { echo "$c 가 없습니다."; exit 1; }; done
python3 -c 'import yaml' || { echo "먼저: sudo apt install -y python3-yaml"; exit 1; }
mysql -e 'SELECT 1' > /dev/null || { echo "root 가 비밀번호 없이 MySQL 에 접속하지 못합니다."; exit 1; }

install -d -m 700 /etc/galle /var/lib/galle /var/backups/galle
install -m 755 galle-ctl galle-gate /usr/local/sbin/
install -m 644 galle-nightly.service galle-nightly.timer galle-recover.service /etc/systemd/system/

# 배포 전용 계정. 홈과 키 파일은 root 소유라 이 계정으로는 고칠 수 없다
id galle-deploy > /dev/null 2>&1 || useradd --system --create-home --shell /bin/sh galle-deploy
home="$(getent passwd galle-deploy | cut -d: -f6)"
chown root:root "$home"; chmod 755 "$home"
install -d -m 755 "$home/.ssh"
printf 'restrict,command="/usr/local/sbin/galle-gate" %s\n' "$(cat galle-deploy.pub)" > "$home/.ssh/authorized_keys"
chmod 644 "$home/.ssh/authorized_keys"

tmp="$(mktemp)"
echo 'galle-deploy ALL=(root) NOPASSWD: /usr/local/sbin/galle-ctl remote, /usr/local/sbin/galle-ctl remote *' > "$tmp"
visudo -cf "$tmp" > /dev/null
install -m 440 "$tmp" /etc/sudoers.d/galle-deploy
rm -f "$tmp"

# 지금은 systemd 의 jar 가 돌고 있다. 첫 Docker 배포가 실패하면 여기로 되돌아온다
[ -f /var/lib/galle/current ] || echo "jar jar" > /var/lib/galle/current

systemctl daemon-reload
systemctl enable --quiet galle-recover.service
echo "설치 완료. 새벽 예약은 아직 꺼져 있습니다."
