project_name=$1

path_to_dir=~/projects/${project_name}

if [ -e $path_to_dir  ]
then
	echo "Ошибка! Директория ${project_name} уже существует!"
	exit 1
fi

mkdir $path_to_dir

cd $path_to_dir

echo "[+] Директория ${path_to_dir} создана..."

git init -q

echo "[+] Репозиторий ${project_name} инициализирован..."

text="
# ${project_name} \n\
\n\
## Рецепт пельменей \n\
\n\
![Пельмени на тарелке](https://abrakadabra.fun/uploads/posts/2021-12/1640133029_7-abrakadabra-fun-p-tarelka-pelmenei-png-13.jpg) \n\
\n\
## Ингредиенты \n\
\n\
|Название|Количество| \n\
|--------|----------| \n\
|Пшеничная мука|750 г| \n\
|Вода|350 мл| \n\
|Куриное яйцо|2 штуки| \n\
|Говядина|300 г| \n\
|Свинина|300 г| \n\
|Репчатый лук|2 головки| \n\
\n\
\n\
1. Приготовление теста: смешать воду с яйцом и солью, получившуюся смесь влить в просеянную муку, замесить тесто и оставить его на 20-30 минут. \n\
\n\
2. Приготовление фарша: пропустить через мясорубку с мелкой решеткой говядину и свинину, добавить в мясо соль, перец, пропущенный через мясорубку лук и мелко рубленный чеснок, все тщательно перемешать. \n\
\n\
3. Готовое тесто разделить на 4 части, каждую часть скатать в жгут толщиной 2 см, нарезать на кусочки шириной 1,5 см и на присыпанной мукой поверхности раскатать их в тонкие лепешки. В центр каждой лепешки выложить по 1 ч. л. фарша, сложить кружок с начинкой пополам и узелком соединить концы. \n\
\n\
4. Варить пельмени в подсоленной воде (2 – 2,5 литра на 30 штук) в течение 8-10 минут. Подавать к столу с маслом, сметаной.\n\
"


echo -e $text >> $path_to_dir/README.md

nano $path_to_dir/README.md

echo "[+] Файл README.md создан..."

git add README.md

git commit -a -m "первый коммит" -q

echo "[+] Первый коммит создан..."

ssh-keygen -t ed25519 -f ~/.ssh/$project_name -N "" -q

cat ~/.ssh/$project_name.pub

config_file_text="Host github.com-${project_name}\n\tHostname github.com\n\tIdentityFile=~/.ssh/${project_name}\n"

echo -e $config_file_text >> ~/.ssh/config

echo "[+] Ключи шифрования созданы..."

username=$2
token=$3
key=$(cat ~/.ssh/${project_name}.pub)


# curl -X POST -u "$username:$token" https://api.github.com/user/repos -d '{"name":${project_name}' > ${project_name}.json

curl -X POST -u "$username:$token" https://api.github.com/user/repos -d "{\"name\":\"${project_name}\"}" > ${project_name}.json

echo "[+] GitHub-репозиторий создан..."

curl -u "$username:$token" -X POST https://api.github.com/repos/$username/$project_name/keys -d "{\"key\":\"${key}\"}"

echo "[+] Ключ шифрования подключён к GitHub..."

chmod 600 ~/.ssh/config

git remote add origin git@github.com:$username/$project_name.git
git branch -M main
git push -u origin main -q

echo "[+] Коммит отправлен на удалённый сервер..."

