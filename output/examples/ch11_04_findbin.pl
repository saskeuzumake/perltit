#!/usr/bin/env perl
# Глава 11. Пример 4: локальная библиотека через FindBin
use strict;
use warnings;
use FindBin qw($Bin);
use File::Path qw(make_path);
use lib "$Bin/lib";

# создаём lib/My/Util.pm на лету, чтобы пример был самодостаточным
make_path("$Bin/lib/My");
open(my $m, ">", "$Bin/lib/My/Util.pm") or die $!;
print $m <<'MODULE';
package My::Util;
use Exporter 'import';
our @EXPORT_OK = qw(double);
sub double { $_[0] * 2 }
1;
MODULE
close($m);

require My::Util;
My::Util->import(qw(double));

print double(21), "\n";              # 42
print "Модуль загружен из: $INC{'My/Util.pm'}\n";
