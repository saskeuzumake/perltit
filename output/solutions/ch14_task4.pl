#!/usr/bin/env perl
# Глава 14. Решение задачи 14.4: гигиена окружения
use strict;
use warnings;

sub clean_env {
    $ENV{PATH} = "/usr/bin:/bin";
    delete @ENV{qw(IFS CDPATH ENV BASH_ENV)};
    return \%ENV;
}

print "PATH до: ", ($ENV{PATH} // "(нет)"), "\n";
clean_env();
print "PATH после: $ENV{PATH}\n";
print "IFS: ", (exists $ENV{IFS} ? "есть" : "удалён"), "\n";
