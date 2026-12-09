#!/usr/bin/env perl
# Глава 3. Пример 3: undef и defined
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %user = (name => "Анна", age => 30);

print "Имя: $user{name}\n";
print "Возраст: $user{age}\n";

# Ключ существует, но значение undef — это не то же самое, что отсутствие ключа
$user{email} = undef;
print "email существует\n" if exists $user{email};
print "email определён\n"  if defined $user{email};   # не напечатается
print "email не задан\n"   unless defined $user{email};
