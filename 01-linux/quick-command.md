```bash
stat application.log
df -h .
du -sh .
du -h ~ --max-depth=1
lsof -i :8003
```

```bash
pwd
ls -l
ls -li
touch application.log
df -i .
du -sh /var/log
lsof +L1
sudo lsof +L1
ls -ld / /home /root /etc /opt /var /tmp /usr /bin /proc /dev
```

```bash
lab=$(mktemp -d)
cd "$lab"
echo "Hello Linux" > original.txt
ln original.txt hard.txt
ln -s original.txt soft.txt
ls -li
stat original.txt
readlink soft.txt
rm original.txt
cat hard.txt
cat soft.txt
echo "Hello Kubernetes" > original.txt
ls -li
cat original.txt
cat hard.txt
cat soft.txt
mv original.txt new.txt
ls -li
cat hard.txt
cat soft.txt
```

```bash
mkdir -p jdk-17 jdk-21 jdk-25
ln -s jdk-17 current
ls -l current
ln -sfnT jdk-21 current
readlink current
ls -l current
java -version
```

```bash
touch application.yml
chmod 640 application.yml
ls -l application.yml
chmod 644 application.yml
ls -l application.yml
mkdir permissions-lab
touch permissions-lab/dummy.txt
chmod 644 permissions-lab/dummy.txt
chmod 600 permissions-lab
ls permissions-lab
(cd permissions-lab)
cat permissions-lab/dummy.txt
chmod 700 permissions-lab
chmod 444 permissions-lab/dummy.txt
rm -f permissions-lab/dummy.txt
rmdir permissions-lab
```

```bash
printf 'open file example\n' > fd-demo.txt
exec 5<fd-demo.txt
rm fd-demo.txt
cat <&5
exec 5<&-
```

```bash
id
id -ru
id -u
id -g
id -Gn
umask
umask -S
ls -ld .
stat -c '%A %a %U %G %d:%i %h %n' .
namei -l "$PWD"
lsof -p "$$"
lsof -nP -iTCP:8003 -sTCP:LISTEN
```
