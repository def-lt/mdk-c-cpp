#!/bin/bash
# Автотесты по потоку данных для time_of_day.c
# Запуск (Git Bash или Linux): bash run_tests.sh
gcc -Wall -Wextra -o time_of_day time_of_day.c || exit 1

passed=0; failed=0
check() { # id, ввод, ожидаемый вывод, ожидаемый код
    out=$(echo "$2" | ./time_of_day); code=$?
    if [ "$out" == "$3" ] && [ "$code" == "$4" ]; then
        echo "[ПРОЙДЕН] $1  ввод: $2  ->  $out (код $code)"; passed=$((passed+1))
    else
        echo "[ПРОВАЛ]  $1  ввод: $2  ->  $out (код $code), ожидалось: $3 (код $4)"; failed=$((failed+1))
    fi
}

check T1 "0 5"   "night 12:05 AM"   0
check T2 "7 30"  "morning 7:30 AM"  0
check T3 "12 0"  "day 12:00 PM"     0
check T4 "18 45" "evening 6:45 PM"  0
check T5 "23 59" "evening 11:59 PM" 0
check T6 "24 0"  "error"            1
check T7 "-1 0"  "error"            1
check T8 "10 60" "error"            1
check T9 "a b"   "error"            1

echo "Итого: пройдено $passed, провалено $failed"
[ $failed -eq 0 ]
