#include <iostream>
#include "CLI11.hpp"

int main(int argc, char* argv[]) {
	CLI::App app{"Программа, которая приветствует пользователя и вычисляет его возраст"};

	std::string userName = "Василий";
	
	app.add_option("-n, --name", userName, "Имя пользователя");
	
	int userBirthYear = 2000;
	
	app.add_option("-y, --year", userBirthYear, "Год рождения пользователя");

	CLI11_PARSE(app, argc, argv);
	
	auto t = time(nullptr);

	auto lt = localtime(&t);

	int currentYear = lt->tm_year + 1900;
	
	int age = currentYear - userBirthYear;

	std::cout << "Привет, " << userName << std::endl;
	
	std::cout << "Ты родился в " << userBirthYear << " году" << std::endl;

	std::cout << "Тебе " << age << " лет" << std::endl;
	return 0;
}
