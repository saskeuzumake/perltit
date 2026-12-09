#!/usr/bin/env perl
# Глава 11. Пример 3: фазы выполнения
use strict;
use warnings;

BEGIN { print "1. BEGIN при компиляции\n" }
INIT  { print "3. INIT перед запуском\n" }
END   { print "5. END при выходе\n" }

print "4. Основной код\n";

CHECK { print "2. CHECK после компиляции\n" }
