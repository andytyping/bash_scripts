mkdir temp_dir

cd temp_dir

PACKAGE_NAME=$1

apt download $PACKAGE_NAME -qq

NAME=`ls`

META_DIR_NAME="${PACKAGE_NAME}_META"

mkdir $META_DIR_NAME

dpkg -e "$NAME" "$META_DIR_NAME"

REPORT_FILE="${PACKAGE_NAME}_REPORT.md"

{
echo "\`\`\`"

figlet -f standard "$PACKAGE_NAME"

echo "\`\`\`"

apt show git 2>/dev/null | sed 's/$/  /' | sed -E 's/(^\b.+?:) /**\1** /g'

DATA_DIR_NAME="${PACKAGE_NAME}_data"

dpkg -x "$NAME" "$DATA_DIR_NAME"

echo "## Структура пакета"

echo "\`\`\`"

tree -L 3 $DATA_DIR_NAME

echo "\`\`\`"

echo "## Файл preinst"

echo "\`\`\`"

cat $META_DIR_NAME/preinst

echo "\`\`\`"

echo "## Файл postinst"

echo "\`\`\`"

cat $META_DIR_NAME/postinst

echo "\`\`\`"

echo "## Файл prerm"

echo "\`\`\`"

cat $META_DIR_NAME/prerm

echo "\`\`\`"

echo "## Файл postrm"

echo "\`\`\`"

cat $META_DIR_NAME/postrm

echo "\`\`\`"
} > "${PACKAGE_NAME}_report.md"

cd ..

mv "temp_dir/${PACKAGE_NAME}_report.md" .

rm -rf temp_dir
