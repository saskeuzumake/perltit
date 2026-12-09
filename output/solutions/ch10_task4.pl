#!/usr/bin/env perl
# Глава 10. Решение задачи 10.4: безопасный вызов команды
use strict;
use warnings;

my @cmd = ("perl", "-e", "exit 3");
system { $cmd[0] } @cmd;

if ($? == -1) {
    print "Запуск не удался: $!\n";
} elsif ($? & 127) {
    printf "Процесс убит сигналом %d\n", $? & 127;
} else {
    printf "Код выхода: %d\n", $? >> 8;
}
