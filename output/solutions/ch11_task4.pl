#!/usr/bin/env perl
# Глава 11. Решение задачи 11.4: фазы и порядок
use strict;
use warnings;

BEGIN { print "B1\n" }
BEGIN { print "B2\n" }
CHECK { print "C1\n" }
CHECK { print "C2\n" }
INIT  { print "I1\n" }
INIT  { print "I2\n" }
END   { print "E1\n" }
END   { print "E2\n" }

print "RUN\n";
