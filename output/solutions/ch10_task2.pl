#!/usr/bin/env perl
# Глава 10. Решение задачи 10.2: информация о среде
use strict;
use warnings;
use Cwd qw(getcwd);

print "OS: $^O\n";
print "Perl: $^V\n";
print "PID: $$\n";
print "CWD: ", getcwd(), "\n";
if (defined $ENV{PATH}) {
    print "PATH: $ENV{PATH}\n";
} else {
    warn "PATH не задан\n";
}
