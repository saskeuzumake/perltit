#!/usr/bin/env perl
# Глава 9. Решение задачи 9.5: безопасная запись
use strict;
use warnings;
use File::Temp qw(tempfile);

sub safe_write {
    my ($path, $text) = @_;
    die "Недопустимый путь: $path\n" if $path =~ /\.\./;

    my ($fh, $tmp) = tempfile(DIR => ".", UNLINK => 0);
    print $fh $text or die "Ошибка записи: $!";
    close($fh)       or die "Ошибка закрытия: $!";

    rename($tmp, $path) or die "Не могу заменить $path: $!";
}

safe_write("out.txt", "данные\n");
print "Записано в out.txt\n";
