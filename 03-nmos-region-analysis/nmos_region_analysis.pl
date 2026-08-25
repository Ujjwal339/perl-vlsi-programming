#!/usr/bin/perl

use strict;
use warnings;

print "\nName : Ujjwal Kumar";
print "\nRoll No. : 230104028\n";

print "\nEnter VGS (V): ";
chomp(my $vgs = <>);

print "Enter VDS (V): ";
chomp(my $vds = <>);

print "Enter threshold voltage VT (V): ";
chomp(my $vth = <>);

print "Enter process parameter kn (A/V^2): ";
chomp(my $kn = <>);

sub op_reg {
    my ($vgs, $vds, $vth) = @_;

    if ($vgs < $vth) {
        return "Cutoff";
    }
    elsif ($vds < ($vgs - $vth)) {
        return "Linear";
    }
    else {
        return "Saturation";
    }
}

sub cur_cal {
    my ($vgs, $vds, $vth, $kn, $region) = @_;
    my $id;

    if ($region eq "Cutoff") {
        $id = 0;
    }
    elsif ($region eq "Linear") {
        $id = $kn * (
            ($vgs - $vth) * $vds - ($vds ** 2) / 2
        );
    }
    else {
        $id = ($kn / 2) * (($vgs - $vth) ** 2);
    }

    return $id;
}

my $region = op_reg($vgs, $vds, $vth);
my $id = cur_cal($vgs, $vds, $vth, $kn, $region);

print "\nNMOS Operating Region : $region\n";
print "Drain Current ID      : $id A\n";
