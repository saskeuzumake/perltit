#!/usr/bin/perl -T
# Глава 14. Пример 1: проверка заражённости
use strict;
use warnings;
use Scalar::Util qw(tainted);

my $arg = shift @ARGV // "10";

print "Режим taint: ", (${^TAINT} ? "включён" : "выключен"), "\n";
print "Аргумент заражён: ", (tainted($arg) ? "да" : "нет"), "\n";

if ($arg =~ /^(\d+)$/) {
    my $safe = $1;
    print "Безопасное число: $safe\n";
} else {
    die "Аргумент не является числом\n";
}
