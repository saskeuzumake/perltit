#!/usr/bin/env perl
# Глава 9. Пример 2: запись отчёта и дописывание лога
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my @rows = (
    [ "Анна",  120 ],
    [ "Борис",  90 ],
);

open(my $out, "> :encoding(UTF-8)", "report.txt")
    or die "Не могу создать report.txt: $!";
printf $out "%-10s %5s\n", "Имя", "Балл";
for my $r (@rows) {
    printf $out "%-10s %5d\n", $r->[0], $r->[1];
}
close($out) or die "Ошибка закрытия report.txt: $!";

open(my $log, ">> :encoding(UTF-8)", "app.log")
    or die "Не могу открыть app.log: $!";
print $log scalar(localtime), " отчёт записан\n";
close($log) or die "Ошибка закрытия app.log: $!";

print "Отчёт записан в report.txt\n";
