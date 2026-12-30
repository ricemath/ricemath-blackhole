*> Written by tools/gen_cobol.py from capi/include/ricemath_blackhole.h. Do not edit.
IDENTIFICATION DIVISION.
PROGRAM-ID. RMBDISP.
DATA DIVISION.
WORKING-STORAGE SECTION.
01 RMB-I PIC 9(4) COMP-5.
01 RMB-J PIC 9(4) COMP-5.
LINKAGE SECTION.
COPY RMBCALL.
PROCEDURE DIVISION USING RMB-CALL.
MAIN-PARA.
    MOVE 0 TO RMB-STATUS
    MOVE 0 TO RMB-NARGS
    MOVE 0 TO RMB-HAS-MODE
    PERFORM VARYING RMB-I FROM 1 BY 1 UNTIL RMB-I > 8
        MOVE RMB-X(RMB-I) TO RMB-MV(RMB-I)
        MOVE RMB-SD(RMB-I) TO RMB-MS(RMB-I)
    END-PERFORM
    IF RMB-CORR-GIVEN = 0
        PERFORM VARYING RMB-I FROM 1 BY 1 UNTIL RMB-I > 64
            MOVE 0 TO RMB-CORR(RMB-I)
        END-PERFORM
    END-IF
    EVALUATE RMB-FN-NAME
    WHEN "kerr_gravitational_radius"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_gravitational_radius" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_kerr_gravitational_radius_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_gravitational_radius_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_gravitational_radius_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_horizon_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_horizon_radius_rg" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_horizon_radius_rg_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_horizon_radius_rg_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_isco_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_isco_radius_rg" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_isco_radius_rg_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_isco_radius_rg_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_photon_orbit_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_photon_orbit_radius_rg" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_photon_orbit_radius_rg_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_photon_orbit_radius_rg_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_orbit_specific_energy"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_orbit_specific_energy" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_orbit_specific_energy_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_orbit_specific_energy_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_isco_efficiency"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_isco_efficiency" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_isco_efficiency_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_isco_efficiency_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_orbital_frequency_hz"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_orbital_frequency_hz" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_kerr_orbital_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_orbital_frequency_hz_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_orbital_frequency_hz_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_radial_epicyclic_frequency_hz"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_radial_epicyclic_frequency_hz" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_kerr_radial_epicyclic_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_radial_epicyclic_frequency_hz_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_vertical_epicyclic_frequency_hz"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_vertical_epicyclic_frequency_hz" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_vertical_epicyclic_frequency_hz_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "kerr_spin_from_isco_efficiency"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_kerr_spin_from_isco_efficiency" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_kerr_spin_from_isco_efficiency_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_kerr_spin_from_isco_efficiency_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_eddington_luminosity_erg_s"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_eddington_luminosity_erg_s" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_eddington_luminosity_erg_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_eddington_luminosity_erg_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_eddington_luminosity_erg_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_eddington_accretion_rate_msun_yr"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_eddington_accretion_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_eddington_accretion_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_thin_disc_flux"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_thin_disc_flux" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_thin_disc_flux_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_thin_disc_flux_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_thin_disc_flux_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_thin_disc_temperature"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_thin_disc_temperature" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_thin_disc_temperature_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_thin_disc_temperature_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_thin_disc_temperature_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_disc_viscous_time_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_disc_viscous_time_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_disc_viscous_time_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_disc_viscous_time_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_disc_viscous_time_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_toomre_q_gas"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_toomre_q_gas" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_toomre_q_gas_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_toomre_q_gas_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_toomre_q_gas_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_bondi_radius"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_bondi_radius" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_bondi_radius_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_bondi_radius_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_bondi_radius_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_bondi_eigenvalue"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_bondi_eigenvalue" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_bondi_eigenvalue_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_bondi_eigenvalue_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_bondi_accretion_rate_msun_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_bondi_accretion_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_bondi_accretion_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "accretion_bondi_hoyle_lyttleton_rate_msun_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "winds_momentum_driven_critical_mass_msun"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_winds_momentum_driven_critical_mass_msun" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_winds_momentum_driven_critical_mass_msun_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_winds_momentum_driven_critical_mass_msun_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "winds_energy_driven_shell_speed_km_s"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_winds_energy_driven_shell_speed_km_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_winds_energy_driven_shell_speed_km_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_winds_energy_driven_shell_speed_km_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "winds_energy_driven_outflow_speed_km_s"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_winds_energy_driven_outflow_speed_km_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_winds_energy_driven_outflow_speed_km_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_winds_energy_driven_outflow_speed_km_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "subgrid_capped_bondi_rate_msun_yr"
        MOVE 5 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_subgrid_capped_bondi_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_subgrid_capped_bondi_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "subgrid_rotation_limited_accretion_factor"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_subgrid_rotation_limited_accretion_factor" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_subgrid_rotation_limited_accretion_factor_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "subgrid_density_boost_factor"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_subgrid_density_boost_factor" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_subgrid_density_boost_factor_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_subgrid_density_boost_factor_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_subgrid_density_boost_factor_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "subgrid_thermal_feedback_power_erg_s"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_subgrid_thermal_feedback_power_erg_s" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_subgrid_thermal_feedback_power_erg_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_subgrid_thermal_feedback_power_erg_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "subgrid_black_hole_growth_rate_msun_yr"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_subgrid_black_hole_growth_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_subgrid_black_hole_growth_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_tidal_radius"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_tidal_radius" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_tidal_radius_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_tidal_radius_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_tidal_radius_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_tidal_radius_rg"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_tidal_radius_rg" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_tidal_radius_rg_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_tidal_radius_rg_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_tidal_radius_rg_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_penetration_factor"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_penetration_factor" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_penetration_factor_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_penetration_factor_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_penetration_factor_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_hills_mass_msun"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_hills_mass_msun" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_hills_mass_msun_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_hills_mass_msun_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_hills_mass_msun_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_debris_energy_spread"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_debris_energy_spread" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_debris_energy_spread_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_debris_energy_spread_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_debris_energy_spread_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_fallback_time_yr"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_fallback_time_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_fallback_time_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_fallback_time_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_fallback_time_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_peak_fallback_rate_msun_yr"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_peak_fallback_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_peak_fallback_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_peak_fallback_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_fallback_rate_msun_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_fallback_rate_msun_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_fallback_rate_msun_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_fallback_rate_msun_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_fallback_rate_msun_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_peak_fallback_eddington_ratio"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_peak_fallback_eddington_ratio" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_peak_fallback_eddington_ratio_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_peak_fallback_eddington_ratio_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_peak_fallback_eddington_ratio_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "tde_super_eddington_end_time_yr"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_tde_super_eddington_end_time_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_tde_super_eddington_end_time_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_tde_super_eddington_end_time_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_tde_super_eddington_end_time_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "binary_chirp_mass_msun"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_binary_chirp_mass_msun" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_binary_chirp_mass_msun_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_binary_chirp_mass_msun_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "binary_eccentricity_enhancement"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_binary_eccentricity_enhancement" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_binary_eccentricity_enhancement_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_binary_eccentricity_enhancement_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "binary_merger_time_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_binary_merger_time_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_binary_merger_time_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_binary_merger_time_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_binary_merger_time_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "binary_stellar_hardening_time_yr"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_binary_stellar_hardening_time_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_binary_stellar_hardening_time_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_binary_stellar_hardening_time_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_binary_stellar_hardening_time_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "gw_gw_frequency_hz"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_gw_gw_frequency_hz" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_gw_gw_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_gw_gw_frequency_hz_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_gw_gw_frequency_hz_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "gw_strain_amplitude_face_on"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_gw_strain_amplitude_face_on" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_gw_strain_amplitude_face_on_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_gw_strain_amplitude_face_on_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_gw_strain_amplitude_face_on_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "gw_background_characteristic_strain"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_gw_background_characteristic_strain" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_gw_background_characteristic_strain_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_gw_background_characteristic_strain_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "gw_hellings_downs"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_gw_hellings_downs" USING
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_gw_hellings_downs_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_gw_hellings_downs_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_final_spin_aligned"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_final_spin_aligned" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_remnant_final_spin_aligned_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_final_spin_aligned_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_final_spin_aligned_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_final_spin"
        MOVE 6 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_final_spin" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_remnant_final_spin_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_final_spin_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_final_spin_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_final_mass_fraction"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_final_mass_fraction" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_remnant_final_mass_fraction_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_final_mass_fraction_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_final_mass_fraction_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_recoil_speed_km_s"
        MOVE 7 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_recoil_speed_km_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY VALUE RMB-X(7)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_remnant_recoil_speed_km_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY VALUE RMB-X(7)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_recoil_speed_km_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_recoil_speed_km_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_orbital_period_yr"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_orbital_period_yr" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_orbital_period_yr_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_orbital_period_yr_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_orbital_period_yr_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_eccentric_anomaly_rad"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_eccentric_anomaly_rad" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_eccentric_anomaly_rad_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_eccentric_anomaly_rad_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_true_anomaly_rad"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_true_anomaly_rad" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_true_anomaly_rad_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_true_anomaly_rad_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_sky_offset_north_arcsec"
        MOVE 6 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_sky_offset_north_arcsec" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_sky_offset_north_arcsec_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_sky_offset_north_arcsec_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_sky_offset_east_arcsec"
        MOVE 6 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_sky_offset_east_arcsec" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_sky_offset_east_arcsec_u" USING
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_sky_offset_east_arcsec_propagate" USING
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_radial_velocity_km_s"
        MOVE 6 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_radial_velocity_km_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_radial_velocity_km_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY VALUE RMB-X(6)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_radial_velocity_km_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_radial_velocity_km_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_schwarzschild_precession_rad"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_schwarzschild_precession_rad" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_schwarzschild_precession_rad_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_schwarzschild_precession_rad_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_schwarzschild_precession_rad_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_relativistic_redshift"
        MOVE 4 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_relativistic_redshift" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_relativistic_redshift_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_relativistic_redshift_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_relativistic_redshift_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_roemer_delay_s"
        MOVE 5 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_roemer_delay_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_roemer_delay_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_roemer_delay_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_roemer_delay_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "orbit_shapiro_delay_s"
        MOVE 5 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_orbit_shapiro_delay_s" USING
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_orbit_shapiro_delay_s_with" USING
                BY REFERENCE RMB-SETTINGS
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY VALUE RMB-X(3)
                BY VALUE RMB-X(4)
                BY VALUE RMB-X(5)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_orbit_shapiro_delay_s_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_orbit_shapiro_delay_s_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_qnm_frequency_hz"
        MOVE 2 TO RMB-NARGS
        MOVE 1 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_qnm_frequency_hz" USING
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 2
            CALL "rm_blackhole_remnant_qnm_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY VALUE RMB-X(1)
                BY VALUE RMB-X(2)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_qnm_frequency_hz_u" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_qnm_frequency_hz_propagate" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "remnant_qnm_quality_factor"
        MOVE 1 TO RMB-NARGS
        MOVE 1 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_remnant_qnm_quality_factor" USING
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY VALUE RMB-X(1)
                BY REFERENCE RMB-OUT-VALUE
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 3
            CALL "rmcb_remnant_qnm_quality_factor_u" USING
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY REFERENCE RMB-MEAS(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN 4
            CALL "rm_blackhole_remnant_qnm_quality_factor_propagate" USING
                BY REFERENCE RMB-MODE-KEY
                BY VALUE RMB-MODE-LEN
                BY REFERENCE RMB-X(1)
                BY REFERENCE RMB-SD(1)
                BY REFERENCE RMB-CORR(1)
                BY REFERENCE RMB-GRAD(1)
                BY REFERENCE RMB-UOUT
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_horizon_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_batch_horizon_radius_rg" USING
                BY REFERENCE RMB-BV1(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_isco_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_batch_isco_radius_rg" USING
                BY REFERENCE RMB-BV1(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_photon_orbit_radius_rg"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_batch_photon_orbit_radius_rg" USING
                BY REFERENCE RMB-BV1(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_isco_efficiency"
        MOVE 1 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 1
            CALL "rm_blackhole_batch_isco_efficiency" USING
                BY REFERENCE RMB-BV1(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_orbital_frequency_hz"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 2
            CALL "rm_blackhole_batch_orbital_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-BV1(1)
                BY REFERENCE RMB-BV2(1)
                BY REFERENCE RMB-BV3(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_gw_frequency_hz"
        MOVE 2 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 2
            CALL "rm_blackhole_batch_gw_frequency_hz_with" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-BV1(1)
                BY REFERENCE RMB-BV2(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN "batch_strain_amplitude_face_on"
        MOVE 3 TO RMB-NARGS
        MOVE 0 TO RMB-HAS-MODE
        IF RMB-CORR-GIVEN = 0
            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS
                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J
                MOVE 1 TO RMB-CORR(RMB-I)
            END-PERFORM
        END-IF
        EVALUATE RMB-FORM
        WHEN 2
            CALL "rm_blackhole_batch_strain_amplitude_face_on_with" USING
                BY REFERENCE RMB-SETTINGS
                BY REFERENCE RMB-BV1(1)
                BY REFERENCE RMB-BV2(1)
                BY REFERENCE RMB-BV3(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-BOUT(1)
                BY VALUE RMB-LEN
                BY REFERENCE RMB-DETAIL
                RETURNING RMB-STATUS
            END-CALL
        WHEN OTHER
            MOVE 1000 TO RMB-STATUS
        END-EVALUATE
    WHEN OTHER
        MOVE 1001 TO RMB-STATUS
    END-EVALUATE
    GOBACK.
END PROGRAM RMBDISP.
