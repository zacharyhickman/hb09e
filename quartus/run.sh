#!/bin/sh

quartus_map --read_settings_files=on --write_settings_files=off hb09e_core -c hb09e_core
quartus_fit --read_settings_files=off --write_settings_files=off hb09e_core -c hb09e_core
quartus_asm --read_settings_files=off --write_settings_files=off hb09e_core -c hb09e_core
quartus_sta hb09e_core -c hb09e_core

