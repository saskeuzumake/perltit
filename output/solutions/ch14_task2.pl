#!/usr/bin/env perl
# Глава 14. Решение задачи 14.2: безопасный вызов grep
use strict;
use warnings;

sub safe_grep {
    my ($pattern, @files) = @_;
    die "Нет шаблона\n" unless defined $pattern;
    die "Нет файлов\n" unless @files;

    # портируемый «grep» на самом Perl, без shell
    my @cmd = ($^X, '-ne',
        'BEGIN { $p = shift } print "$ARGV:$.:$_" if index($_, $p) >= 0',
        '--', $pattern, @files);

    my $status = system { $cmd[0] } @cmd;
    if ($status == -1) {
        die "Не удалось запустить perl: $!\n";
    } elsif ($status & 127) {
        die "Процесс убит сигналом ", ($status & 127), "\n";
    }
    return $status >> 8;   # 0 — найдено, 1 — не найдено, 2 — ошибка
}

my $code = safe_grep("use", $0);
print "Код поиска: $code\n";
