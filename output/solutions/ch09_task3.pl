#!/usr/bin/env perl
# Глава 9. Решение задачи 9.3: журнал посещений
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

sub log_event {
    my ($file, $message) = @_;
    open(my $fh, ">> :encoding(UTF-8)", $file)
        or die "Не могу открыть журнал $file: $!";
    print $fh scalar(localtime), " $message\n"
        or die "Ошибка записи в $file: $!";
    close($fh) or die "Ошибка закрытия $file: $!";
}

log_event("events.log", "пользователь вошёл");
print "Запись добавлена в events.log\n";
