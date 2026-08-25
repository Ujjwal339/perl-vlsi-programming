#!/usr/bin/perl

use strict;
use warnings;

my @words = qw(power layout mosfet verilog routing timing);
my $secret = $words[int(rand(@words))];
my $guessed = "_" x length($secret);
my $attempts = 6;

sub guessingalgo {
    my ($secret, $guess, $guessed) = @_;

    for (my $i = 0; $i < length($secret); $i++) {
        if (substr($secret, $i, 1) eq $guess) {
            substr($guessed, $i, 1) = $guess;
        }
    }

    return $guessed;
}

print "VLSI Keyword Guessing Game\n";

while ($attempts > 0 && $guessed ne $secret) {
    print "\nWord: $guessed\n";
    print "Attempts left: $attempts\n";
    print "Enter a letter or word: ";

    chomp(my $input = <>);
    $input = lc $input;

    if (length($input) == 1) {
        if ($secret =~ /\Q$input\E/) {
            $guessed = guessingalgo($secret, $input, $guessed);
        }
        else {
            $attempts--;
        }
    }
    elsif ($input eq $secret) {
        $guessed = $secret;
        last;
    }
    else {
        $attempts--;
    }
}

my $result = ($guessed eq $secret) ? "WIN" : "LOSE";

print "\nGame Result: $result\n";
print "Secret word : $secret\n";

open my $tcl, ">", "result.tcl"
    or die "Can't create result.tcl: $!\n";

print $tcl "puts \"Game Result: $result\"\n";
print $tcl "puts \"Keyword was: $secret\"\n";

close $tcl;

print "TCL result file generated: result.tcl\n";
