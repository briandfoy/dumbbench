#!perl

=encoding utf8

=head1 NAME

115_bdumb_float.t - test $Benchmark::Dumb::Float

=head1 DESCRIPTION

These tests check the C<float> argument that L<Benchmark::Dumb> passes to
C<< Dumbbench->new >>. They stop there, so no benchmark runs.

=head1 TESTS

=over 4

=cut

use strict;
use warnings;

use Test::More;

# Returns the float argument that Dumbbench->new gets. It stops there, so no
# benchmark runs.
sub float_passed {
	my $passed = 'Dumbbench->new was not called';

	no warnings 'once'; # Dumbbench isn't loaded yet
	local *Dumbbench::new = sub {
		my( $class, %args ) = @_;
		$passed = exists $args{'float'} ? $args{'float'} : 'not passed';
		die "stop here\n";
		};
	eval { Benchmark::Dumb::timeit( 6, sub { 1 } ) };

	return $passed;
	}

=item * load

The module loads, and C<$Float> is undefined before anything touches it.

=cut

subtest 'load' => sub {
	use_ok 'Benchmark::Dumb', 'timeit';
	is $Benchmark::Dumb::Float, undef, '$Float is undefined by default';
	};

=item * argument passing

C<$Float> is a plain true or false check, just like standard Perl. When it's
undefined, C<float> isn't passed. A false value passes C<0>, and a true value
passes C<1>.

=cut

subtest 'argument passing' => sub {
	subtest 'nothing' => sub {
		subtest 'undef' => sub {
			local $Benchmark::Dumb::Float = undef;
			is float_passed(), 'not passed', 'undef passes no float';
			};
		};

	subtest 'false' => sub {
		subtest 'the number 0' => sub {
			local $Benchmark::Dumb::Float = 0;
			is float_passed(), 0, '0 passes 0';
			};

		subtest 'the string 0' => sub {
			local $Benchmark::Dumb::Float = '0';
			is float_passed(), 0, '0 passes 0';
			};

		subtest 'the empty string' => sub {
			local $Benchmark::Dumb::Float = '';
			is float_passed(), 0, "'' passes 0";
			};

		subtest 'the number 0E0' => sub {
			local $Benchmark::Dumb::Float = 0E0;
			is float_passed(), 0, '0E0 passes 0';
			};
		};

	subtest 'true' => sub {
		subtest 'the number 1' => sub {
			local $Benchmark::Dumb::Float = 1;
			is float_passed(), 1, '1 passes 1';
			};

		subtest 'a true string' => sub {
			local $Benchmark::Dumb::Float = 'yes';
			is float_passed(), 1, 'yes passes 1';
			};

		subtest 'the string 0E0' => sub {
			local $Benchmark::Dumb::Float = '0E0';
			is float_passed(), 1, '0E0 passes 1';
			};

		subtest 'the string 00' => sub {
			local $Benchmark::Dumb::Float = '00';
			is float_passed(), 1, '00 passes 1';
			};

		subtest 'the string 0.0' => sub {
			local $Benchmark::Dumb::Float = '0.0';
			is float_passed(), 1, '0.0 passes 1';
			};

		subtest 'the string fred' => sub {
			local $Benchmark::Dumb::Float = 'fred';
			is float_passed(), 1, 'fred passes 1';
			};
		};
	};

done_testing();

=back

=head1 SEE ALSO

L<Benchmark::Dumb/$Benchmark::Dumb::Float>

=head1 SOURCE AVAILABILITY

This module is in GitHub:

	https://github.com/briandfoy/dumbbench

=head1 AUTHOR

brian d foy, C<< <briandfoy@pobox.com> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2027, brian d foy. All rights reserved.

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.8.1 or,
at your option, any later version of Perl 5 you may have available.

=cut
