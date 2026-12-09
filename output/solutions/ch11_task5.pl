#!/usr/bin/env perl
# Глава 11. Решение задачи 11.5: загрузка по требованию
use strict;
use warnings;

sub load {
    my ($module) = @_;
    my $ok = eval "require $module; 1";
    if (!$ok) {
        warn "Не удалось загрузить $module: $@";
        return;
    }
    (my $path = "$module.pm") =~ s{::}{/}g;
    print "$module загружен из $INC{$path}\n";
}

load("Data::Dumper");
load("No::Such::Module");
