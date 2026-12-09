#!/usr/bin/env perl
# Глава 5. Пример 2: сигнатуры
use strict;
use warnings;
use v5.36;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

sub greet ($name, $greeting = "Привет") {
    return "$greeting, $name!";
}

say greet("Анна");
say greet("Борис", "Здравствуйте");
