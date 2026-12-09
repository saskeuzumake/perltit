#!/usr/bin/env perl
# Глава 11. Решение задачи 11.3: проверка версии
use strict;
use warnings;
use File::Path qw(make_path);

use lib "tmp_lib";
make_path("tmp_lib/My");
open(my $m, ">", "tmp_lib/My/Mod.pm") or die $!;
print $m <<'MODULE';
package My::Mod;
our $VERSION = '2.10';
sub hello { "hi" }
1;
MODULE
close($m);

require My::Mod;
My::Mod->VERSION(2.00);      # минимум 2.00
print My::Mod::hello(), "\n";

# My::Mod->VERSION(3.00);    # ошибка: версия 2.10 меньше 3.00
