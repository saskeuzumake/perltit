#!/usr/bin/env perl
# Глава 3. Решение задачи 3.5: безопасный доступ к undef
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %config = (host => "localhost", timeout => undef);
my $timeout = $config{timeout} // 30;
my $host    = $config{host} // "127.0.0.1";

print "host=$host timeout=$timeout\n";
