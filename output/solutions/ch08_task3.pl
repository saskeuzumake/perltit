#!/usr/bin/env perl
# Глава 8. Решение задачи 8.3: удаление HTML-тегов
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my $html = "<p>Привет, <b>мир</b>!</p>";
my $text = $html;
$text =~ s/<[^>]*>//g;
print "$text\n";   # Привет, мир!
