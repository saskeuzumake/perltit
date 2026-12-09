#!/usr/bin/env perl
# Глава 13. Решение задачи 13.5: безопасная локализация
use strict;
use warnings;

sub slurp {
    my ($file) = @_;
    open(my $fh, "<", $file) or die "Не могу открыть $file: $!";
    my $content;
    {
        local $/;              # локально: undef — читать всё
        $content = <$fh>;
    }
    close($fh) or die "Не могу закрыть $file: $!";
    return $content;
}

print length(slurp($0)), " байт\n";
