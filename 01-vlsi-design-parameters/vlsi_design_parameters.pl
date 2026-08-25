#!/usr/bin/perl

use strict;
use warnings;

print "\nName : Ujjwal Kumar";
print "\nRoll No. : 230104028\n";

print "Enter VLSI design: ";
chomp(my $design = <>);

print "Enter technology node (nm): ";
chomp(my $technology_node = <>);

print "Enter number of logic gates: ";
chomp(my $gate_count = <>);

print "Enter operating frequency (MHz): ";
chomp(my $frequency = <>);

my @delays;
my $total_delay = 0;

for (my $i = 0; $i < 3; $i++) {
    print "Enter delay of module ", ($i + 1), " (ns): ";
    chomp(my $delay = <>);

    push @delays, $delay;
    $total_delay += $delay;
}

my $average_delay = $total_delay / @delays;

my %vlsi = (
    "Design_name"   => $design,
    "Technology_node" => $technology_node,
    "Gate_count"    => $gate_count,
    "Frequency"     => $frequency,
    "Total_delay"   => $total_delay,
    "Average_delay" => $average_delay,
    "Module_delays" => \@delays,
);

print "\n----- VLSI Design Summary -----\n";
print "Design name      : $vlsi{Design_name}\n";
print "Technology node  : $vlsi{Technology_node} nm\n";
print "Gate count       : $vlsi{Gate_count}\n";
print "Frequency        : $vlsi{Frequency} MHz\n";

for (my $i = 0; $i < @delays; $i++) {
    print "Module ", ($i + 1), " delay : $delays[$i] ns\n";
}

print "Total delay      : $vlsi{Total_delay} ns\n";
printf "Average delay    : %.2f ns\n", $vlsi{Average_delay};

my $performance_level;

if ($average_delay < 5) {
    $performance_level = "High";
}
elsif ($average_delay >= 5 && $average_delay < 10) {
    $performance_level = "Moderate";
}
else {
    $performance_level = "Worse";
}

print "Performance level: $performance_level\n";
