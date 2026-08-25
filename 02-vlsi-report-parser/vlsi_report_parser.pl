#!/usr/bin/perl

use strict;
use warnings;

my %data;
my $wns;
my $total_power;

# Read resource utilization report.
open my $fh, "<", "utilization.rpt"
    or die "Can't open utilization.rpt: $!\n";

while (my $line = <$fh>) {
    chomp $line;

    if ($line =~ /LUTs|Registers|DSPs|BRAMs/i) {
        $data{util} .= "$line\n";
    }
}
close $fh;

# Read power report.
open $fh, "<", "power.rpt"
    or die "Can't open power.rpt: $!\n";

while (my $line = <$fh>) {
    chomp $line;

    if ($line =~ /Dynamic Power|Leakage Power|Total Power/i) {
        $data{power} .= "$line\n";
    }

    if ($line =~ /Total\s+Power\s*=\s*(-?\d+(?:\.\d+)?)/i) {
        $total_power = $1;
    }
}
close $fh;

# Read timing report.
open $fh, "<", "timing.rpt"
    or die "Can't open timing.rpt: $!\n";

while (my $line = <$fh>) {
    chomp $line;

    if ($line =~ /WNS|TNS/i) {
        $data{timing} .= "$line\n";
    }

    if ($line =~ /WNS\s*=\s*(-?\d+(?:\.\d+)?)/i) {
        $wns = $1;
    }
}
close $fh;

# Read tool run log.
open $fh, "<", "run.log"
    or die "Can't open run.log: $!\n";

while (my $line = <$fh>) {
    chomp $line;

    if ($line =~ /ERROR|FAILED/i) {
        $data{log} .= "$line\n";
    }
}
close $fh;

# Generate consolidated report.
open $fh, ">", "final_report.txt"
    or die "Can't create final_report.txt: $!\n";

print $fh "Name: Ujjwal Kumar\n";
print $fh "Roll No.: 230104028\n";
print $fh "\nVLSI DESIGN SUMMARY REPORT\n";

print $fh "\nResource Utilization:\n";
print $fh ($data{util} // "No matching resource data found.\n");

print $fh "\nPower Report (Watts):\n";
print $fh ($data{power} // "No matching power data found.\n");

print $fh "\nTiming Report:\n";
print $fh ($data{timing} // "No matching timing data found.\n");

print $fh "\nRun Log Errors:\n";
print $fh ($data{log} // "No ERROR or FAILED messages found.\n");

if (defined $wns && $wns < 0) {
    print $fh "Timing violation detected: WNS = $wns\n";
}
else {
    print $fh "Timing check: No WNS violation detected.\n";
}

if (defined $total_power && $total_power > 2) {
    print $fh "Power violation detected: Total Power = $total_power W\n";
}
elsif (defined $total_power) {
    print $fh "Power check: No power violation detected.\n";
}
else {
    print $fh "Power check: Total Power value not found.\n";
}

close $fh;

print "VLSI summary report generated: final_report.txt\n";
