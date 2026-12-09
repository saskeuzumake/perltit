#!/usr/bin/env perl
# Глава 12. Решение задачи 12.1: класс «Счёт»
use strict;
use warnings;

package Account;

sub new {
    my ($class, %args) = @_;
    return bless { balance => $args{balance} // 0 }, $class;
}
sub balance { return $_[0]->{balance} }
sub deposit {
    my ($self, $x) = @_;
    die "Сумма должна быть положительной" unless $x > 0;
    $self->{balance} += $x;
    return 1;
}
sub withdraw {
    my ($self, $x) = @_;
    return 0 if $x <= 0 || $x > $self->{balance};
    $self->{balance} -= $x;
    return 1;
}

package main;
my $a = Account->new(balance => 100);
$a->deposit(50);
print $a->balance, "\n";          # 150
print $a->withdraw(500), "\n";    # 0
print $a->balance, "\n";          # 150
