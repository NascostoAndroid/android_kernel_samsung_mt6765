// SPDX-License-Identifier: GPL-2.0
/*
 * Galaxy A12 (SM-A125M): stand-ins for hooks that code in this tree calls
 * without a guard. On the Galaxy A03s (hs03s) the Huaqin touch and
 * boot-mode modules provide the tpd and hq_* ones; the SCP dump and TSP
 * command history come from Samsung parts of the stock A12 kernel that are
 * not carried here. All are weak so a real implementation wins.
 */
#include <linux/types.h>
#include <linux/compiler.h>
#include <linux/string.h>
#include <linux/init.h>
#include <mt-plat/mtk_boot_common.h>

/* No MTK tpd smart wakeup: the A12 touch drivers handle their own LP mode. */
int __weak mtk_tpd_smart_wakeup_support(void)
{
	return 0;
}

int __weak tpd_driver_esd_suspend(void)
{
	return 0;
}

int __weak tpd_driver_esd_resume(void)
{
	return 0;
}

/*
 * Neither the stock A12 kernel nor this tree implements get_boot_mode().
 * The only user is the USB driver, which wants to know about off-mode
 * charging; the bootloader passes androidboot.mode=charger for that.
 */
int __weak hq_get_boot_mode(void)
{
	if (strstr(saved_command_line, "androidboot.mode=charger"))
		return KERNEL_POWER_OFF_CHARGING_BOOT;
	return NORMAL_BOOT;
}

/* No SCP RAM dump support in this tree's SCP driver: the SHUB skips it. */
int __weak get_scp_dump_size(void)
{
	return 0;
}

/*
 * CONFIG_SEC_DEBUG_TSP_LOG is not carried: the command history is not kept. The argument is the
 * command being run (sec_cmd_store passes cmd.cmd), so it must be left untouched.
 */
void __weak sec_debug_tsp_command_history(char *buf)
{
}
