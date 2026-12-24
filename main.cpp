#include <fstream>
#include <iomanip>
#include <iostream>
#include <optional>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <pqxx/pqxx>
#include <cstdlib> 

#ifndef SQL_DIR
#define SQL_DIR "database" 
#endif

using namespace std;

string readSqlFile(const string& inputPath) {
    const string path = string(SQL_DIR) + "/" + inputPath;
    ifstream file(path);
    if (!file)
        throw runtime_error("Не найден файл: " + path);

    stringstream buffer;
    buffer << file.rdbuf();
    return buffer.str();
}

void printResult(const pqxx::result& res) {
    if (res.empty()) {
        cout << "(нет данных)\n";
        return;
    }

    const int cols  = static_cast<int>(res.columns());
    const int width = 22;

    for (int i = 0; i < cols; ++i)
        cout << left << setw(width) << res.column_name(i);
    cout << "\n" << string(cols * width, '-') << "\n";

    for (const auto& row : res) {
        for (const auto& field : row) {
            cout << left << setw(width)
                      << (field.is_null() ? "NULL" : field.c_str());
        }
        cout << "\n";
    }
    cout << "Строк: " << res.size() << "\n";
}

string quoteValue(const string& value) {
    string result = "'";
    for (char c : value) {
        if (c == '\'' || c == '\\')
            result += '\\';
        result += c;
    }
    return result + "'";
}

string makeConnectionString() {
    const char* password = getenv("VINYL_DB_PASSWORD");

    if (password == nullptr || string(password).empty())
        throw runtime_error(
            "не задана переменная окружения VINYL_DB_PASSWORD");

    return "dbname=vinyl_shop user=postgres host=localhost port=5432 "
           "client_encoding=UTF8 password=" + quoteValue(password);
}

struct MenuItem {
    string title;      
    string file;       
    bool needsParam;       
    string prompt;     
};

void runQuery(pqxx::connection& conn, const MenuItem& item) {
    const string sql = readSqlFile(item.file);

    pqxx::work txn(conn);
    pqxx::result res;

    if (item.needsParam) {
        cout << item.prompt;
        string param;
        getline(cin, param);
        res = txn.exec_params(sql, param);
    } else {
        res = txn.exec(sql);
    }

    txn.commit();
    printResult(res);
}

void addCustomer(pqxx::connection& conn) {
    string name, email, phone;
    cout << "ФИО: "; getline(cin, name);
    cout << "Email: "; getline(cin, email);
    cout << "Телефон (необяз): "; getline(cin, phone);

    // Пустой телефон сохраняем как NULL
    optional<string> phoneParam;
    if (!phone.empty())
        phoneParam = phone;

    const string sql = readSqlFile("queries/11_add_customer.sql");

    pqxx::work txn(conn);
    txn.exec_params(sql, name, email, phoneParam);
    txn.commit();

    cout << "Клиент добавлен.\n";
}

int main() {
#ifdef _WIN32
    system("chcp 65001 > nul");   // UTF-8 в консоли Windows
#endif

    const vector<MenuItem> menu = {
        {"Каталог пластинок (INNER JOIN)",
         "queries/catalog.sql", false, ""},
        {"Исполнители без пластинок (LEFT JOIN)",
         "queries/artists_without_records.sql", false, ""},
        {"Жанры и количество пластинок (RIGHT JOIN)",
         "queries/genres_count.sql", false, ""},
        {"Поставщики и пластинки (FULL JOIN)",
         "queries/suppliers_full.sql", false, ""},
        {"Выручка по жанрам (GROUP BY, SUM)",
         "queries/genre_revenue.sql", false, ""},
        {"Лейблы со средней ценой > 2000 (HAVING)",
         "queries/labels_avg_price.sql", false, ""},
        {"Пластинки дороже средней цены (подзапрос)",
         "queries/above_avg_price.sql", false, ""},
        {"Поиск дубликатов пластинок",
         "queries/duplicates.sql", false, ""},
        {"Клиенты, купившие жанр (параметр, JOIN x4)",
         "queries/customers_by_genre.sql", true,
         "Введите жанр (например, Jazz): "},
        {"Участие исполнителя в пластинках (UNION, параметр)",
         "queries/artist_participation.sql", true,
         "Введите имя исполнителя (например, Pharrell Williams): "},
    };

    try {
        pqxx::connection conn(makeConnectionString());
        cout << "Подключение к базе '" << conn.dbname() << "' успешно!\n";

        while (true) {
            cout << "\n     МЕНЮ\n";
            for (size_t i = 0; i < menu.size(); ++i)
                cout << (i + 1) << ". " << menu[i].title << "\n";
            cout << "11. Добавить клиента\n";
            cout << "0. Выход\n";
            cout << "Выбор: ";

            string line;
            getline(cin, line);

            int choice = 0;
            try {
                choice = stoi(line);
            } catch (...) {
                choice = -1;  
            }

            if (choice == 0)
                break;

            try {
                if (choice >= 1 && choice <= static_cast<int>(menu.size()))
                    runQuery(conn, menu[choice - 1]);
                else if (choice == 11)
                    addCustomer(conn);
                else
                    cout << "Неверный пункт меню.\n";
            } catch (const exception& e) {
                // Ошибка (нет файла, дубликат email и т.п.) не завершает программу
                cout << "Ошибка: " << e.what() << "\n";
            }
        }
    } catch (const exception& e) {
        cerr << "Не удалось подключиться к БД: " << e.what() << "\n";
        return 1;
    }

    cout << "Программа завершена.\n";
    return 0;
}
