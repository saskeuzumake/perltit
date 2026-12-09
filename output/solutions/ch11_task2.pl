#!/usr/bin/env perl
# Глава 11. Решение задачи 11.2: модуль с экспортом
use strict;
use warnings;
use File::Path qw(make_path);

use lib "tmp_lib";
make_path("tmp_lib/My");
open(my $m, ">", "tmp_lib/My/Text.pm") or die $!;
print $m <<'MODULE';
package My::Text;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = qw(trim upper);

sub trim  { my $s = shift; $s =~ s/^\s+|\s+$//g; return $s }
sub upper { return uc $_[0] }

1;
MODULE
close($m);

require My::Text;
My::Text->import(qw(trim upper));

print trim("  hello  "), "\n";
print upper("world"), "\n";
