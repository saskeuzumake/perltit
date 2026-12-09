#!/usr/bin/env perl
# Глава 12. Пример 3: полиморфизм
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package TextDoc;
sub new { my ($c, %a) = @_; bless { text => $a{text} // "" }, $c }
sub render { my $self = shift; return $self->{text} }

package HtmlDoc;
sub new { my ($c, %a) = @_; bless { text => $a{text} // "" }, $c }
sub render { my $self = shift; return "<p>" . $self->{text} . "</p>" }

package main;

my @docs = (
    TextDoc->new(text => "привет"),
    HtmlDoc->new(text => "привет"),
);
print $_->render, "\n" for @docs;
print ref($_), "\n" for @docs;
