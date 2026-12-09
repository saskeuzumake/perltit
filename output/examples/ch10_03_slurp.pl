#!/usr/bin/env perl
# Глава 10. Пример 3: slurp и разделители вывода
use strict;
use warnings;
use File::Temp qw(tempfile);

my ($tmp, $file) = tempfile(UNLINK => 1);
print $tmp "строка 1\nстрока 2\nстрока 3\n";
close $tmp;

open(my $fh, "<", $file) or die $!;

{
    local $/;                # slurp: весь файл одной строкой
    my $all = <$fh>;
    print "Символов: ", length($all), "\n";
}
close $fh;

open(my $fh2, "<", $file) or die $!;
{
    local $\ = "\n";         # добавлять \n к каждому print
    local $, = " | ";        # разделитель аргументов print
    while (<$fh2>) {
        chomp;
        print $., $_;        # номер строки и текст
    }
}
close $fh2;
