#!/usr/bin/env perl
# Глава 14. Пример 3: безопасный запуск команды
use strict;
use warnings;

my $arg = $ARGV[0] // "demo";
$arg =~ /^([-\w.\/]+)$/ or die "Недопустимый аргумент\n";
my $safe = $1;

# список аргументов: shell не участвует
my $status = system { $^X } $^X, '-e', 'print "Получено: @ARGV\n"', '--', $safe;
if ($status == -1) {
    die "Не удалось запустить perl: $!\n";
} elsif ($status & 127) {
    die "Процесс убит сигналом ", ($status & 127), "\n";
} else {
    print "Код выхода: ", ($status >> 8), "\n";
}
