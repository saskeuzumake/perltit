#!/usr/bin/env perl
# Глава 11. Пример 2: модуль с Exporter через require
use strict;
use warnings;
use File::Path qw(make_path);

# каталог должен быть известен во время компиляции
use lib "tmp_lib";

# создаём модуль My/Math.pm уже во время выполнения
make_path("tmp_lib/My");
open(my $m, ">", "tmp_lib/My/Math.pm") or die $!;
print $m <<'MODULE';
package My::Math;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = qw(add mul);
sub add { $_[0] + $_[1] }
sub mul { $_[0] * $_[1] }
1;
MODULE
close($m);

require My::Math;
My::Math->import(qw(add mul));

print add(2, 3), "\n";        # 5
print mul(4, 5), "\n";        # 20
print My::Math::add(10, 20), "\n";   # 30
