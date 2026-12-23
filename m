Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029529;
	b=1jJ8J2BJZr2V36NdkaV8UpXSIsj1KP5dWm9h8IsKiwqyb7ytcfwQuuRSE6fb/wbQ32Xb
	 ceE1x7mp900FOwx2pwxupoLZzSOezmz4+IBlCwzvkXuUVrfpOoaDysegUlR5JE5BnLpUX
	 xZRSqrdMN9++e7mh/RnZeLsqZKwUNl2oHMvcR2u9msmlA/+ttJxDIwSe5m39aAaOy7iId
	 R/z3hDe5YGlUPn2W9P9L2SkowSHJrprN7cI2OGNh6nkAohxXovGIIsLyHqvUOYEU+t7ZG
	 MA5/GYmPfKZItMAuq0jZj+XjTMJaFQrcbhxF+giPbXFuqb5cl5m4CwxI5oMjEhGdsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029529;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=9MBi2AditY1k/SwCdKZ2NIZyNzW/Rriu9Tz95xAWjAQ=;
	b=vrO7ZAxh+ZpTmH/RSfZytpIMFWMP2uZkPG2n8LMPxWFMchla5P+onvBOD+zEQqTSrokm
	 xYcKR6IJejef8H29iI0sqb9mIv1NfiGx/wSjxB98opug200jDgoF2WhwmOO8Wbz4Pv/Kx
	 K2FhMW9h4ocxSmje5SrofW2e2KcGGni19yHmoVqrJoySVQFqZa0bBXIKlez++RiLdDI9c
	 8zwXs+a4oF6lEHjRm8I3kLjkw5f6XexBpL87FQ850eInkCpz+QS3QVVyaje7jHhlzj/mz
	 gtWbgbLokuttLg39XlbTuLwMsAODGWQOLf6axclmjClMFZKSSwqsk+MU+Wzf+lSK0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=bHxSWiNQ;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186A9606A68D;
	Wed, 23 Dec 2026 12:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186A9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=bHxSWiNQ
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1798029520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9MBi2AditY1k/SwCdKZ2NIZyNzW/Rriu9Tz95xAWjAQ=;
	b=bHxSWiNQip3NQZLK77kOh05QDUrIw029Ez1sD8zVrKhGCBci3rHlzbNqRpiHZ6TXe7bx0B
	+RC8fJ5gFn7HVabESByQ1bACqzSJS+xdi3u2WqFzlGYUFRLMQDPqnQDen9xbB3jSLomSn8
	1sHcw1e+vXSyvWkeG0zeXth9BcxzUONJYEX0aECWadlbzLpNRlKgABAzwNKu/XfTCQ+9RX
	0FCS71P5uoLY3XBEZGrCUmvHkacnqhDOOOIP7+80Z1hC2D6Duoxae3Xu00A1jD53Vx/EeN
	sLOjB55Vm+jZeEg1tnJn0i9fk5W1UmjHl+hdEYlcsp+7+CROE+HMxUezTSrIcw==
Date: Wed, 23 Dec 2026 13:38:07 +0100
Subject: [PATCH v6] firmware: dmi: Add support for reading the SMBIOS3
 entry point from DT
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dmi-smbios-from-dt-v6-1-3c2a2cbee1de@kontron.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtQRxOoV5EujJm0U4iRjEpBv
 HujXb7F/zsoZ2GFrtoh8yYqaSqwtwrG9zC9GMUXA93J1kQN+iio0UlSDDlF9AtaQ0NTB9Oah4M
 SzpmDfK9p//xbV/fhcTlPcBw/ngpQjnYAAAA=
X-Change-ID: 20261223-dmi-smbios-from-dt-652a31f5459b
To: Jean Delvare <jdelvare@suse.com>
Cc: Adriana Nicolae <adriana@arista.com>, Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Rob Herring <robh@kernel.org>, linux-efi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frieder Schrempf <frieder.schrempf@kontron.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=5465;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=VAZo08KQkIvwHUDQ3LQo0bxNsyJYiYBh0r5uJMf7Wms=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7wInK8994l5+Svr3Soe+f17eV+v+yVs66cFFUvVj7w
 slVHC4+HaUsDGJcDLJiiixS/Bavbc1ifeSPVUfBzGFlAhnCwMUpABMpcmJk+HHIdvJvfpteUafv
 OR3/AzibLfqO3OfMzjji9nhOmN//OkaGB2/PX6hStZPceei58QH7k+ylrHNtcn6qry1b41F9bmI
 tCwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Adriana Nicolae <adriana@arista.com>

On non-EFI systems booted with a device tree, the kernel has no way to
find the SMBIOS tables. The SMBIOS reference specification only defines
discovery through the EFI configuration table on non-x86 systems.

The "smbios3-entrypoint" property of the /chosen node (dt-schema
chosen.yaml) carries the physical address of the SMBIOS3 entry point
structure. U-Boot sets it when it generates SMBIOS tables, so the
tables are also available to kernels booted without EFI.

When not booted via EFI, read the entry point address from that
property and parse the tables from there. EFI configuration tables
keep taking precedence, and the legacy memory scan fallback still runs
if the property is absent or does not point to a valid entry point.

Signed-off-by: Adriana Nicolae <adriana@arista.com>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
This is a resend of Adriana's series [1], which got reviews from Ard and
Ilias up to v4 but was never applied. The DT property it relies on has
since been added to dt-schema (chosen.yaml, "smbios3-entrypoint") [2],
and U-Boot already sets it when booting without EFI. We need this on
Kontron boards that boot Linux with booti/bootm.

I dropped the Reviewed-by tags from v4, because the property parsing
changed in this version.

Changes in v6:
  - Accept the property as one or two cells, matching its "address"
    type in the dt-schema binding (U-Boot writes two cells).
  - Use of_chosen instead of looking up /chosen.
  - Fix the comment at the call site: the DT is only consulted when not
    booted via EFI, not when the EFI lookup fails.
  - Fix kernel-doc and checkpatch warnings.
  - Change the subject prefix to "firmware: dmi:" and reword the commit
    message.
  - Drop the Reviewed-by tags (see above).

Changes in v5:
  - Removed linux,smbios3-entrypoint.yaml file and the first patch.
  - Renamed property to "smbios3-entrypoint".

Changes in v4:
  - Renamed linux,smbios3-table.yaml file, removed mention of ARM/ARM64
    (Patch 1/2).
  - Drop the second definition of dmi_scan_from_dt() and fold checking
    for CONFIG_OF (Patch 2/2).
  - Drop unnecessary goto on the success case (Patch 2/2).
  - Replace magic number for entrypoint size with SMBIOS3_ENTRY_POINT_SIZE
    definition (Patch 2/2).

Changes in v3:
  - Removed linux,smbios-table property, only keep the SMBIOSv3 property
    (Patch 1/2).
  - Search DT for linux,smbios3-table only, removed the code searching
    for the previous property (Patch 2/2).

Changes in v2:
  - Add missing Device Tree binding documentation (Patch 1/2).
  - Split the original patch into a 2-part series (binding + driver).
  - (No functional changes to the driver code in patch 2/2).

[1] https://lore.kernel.org/all/20251031115917.713105-1-adriana@arista.com/
[2] https://github.com/devicetree-org/dt-schema/pull/177
---
 drivers/firmware/dmi_scan.c | 49 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/firmware/dmi_scan.c b/drivers/firmware/dmi_scan.c
index a3f7dabd49554..7341f56a1b55e 100644
--- a/drivers/firmware/dmi_scan.c
+++ b/drivers/firmware/dmi_scan.c
@@ -11,6 +11,7 @@
 #include <linux/efi.h>
 #include <linux/memblock.h>
 #include <linux/random.h>
+#include <linux/of.h>
 #include <asm/dmi.h>
 #include <linux/unaligned.h>
 
@@ -18,6 +19,8 @@
 #define SMBIOS_ENTRY_POINT_SCAN_START 0xF0000
 #endif
 
+#define SMBIOS3_ENTRY_POINT_SIZE 32
+
 struct kobject *dmi_kobj;
 EXPORT_SYMBOL_GPL(dmi_kobj);
 
@@ -674,6 +677,45 @@ static int __init dmi_smbios3_present(const u8 *buf)
 	return 1;
 }
 
+/**
+ * dmi_scan_from_dt - Find the SMBIOS3 entry point via the device tree
+ *
+ * Non-EFI bootloaders can pass the physical address of the SMBIOS3 entry
+ * point structure in the "smbios3-entrypoint" property of the /chosen node.
+ * The property is encoded as one or two cells.
+ *
+ * Return: true if a valid SMBIOS3 entry point was found, false otherwise.
+ */
+static bool __init dmi_scan_from_dt(void)
+{
+	char buf[SMBIOS3_ENTRY_POINT_SIZE];
+	const void *prop;
+	void __iomem *p;
+	u64 addr;
+	int len;
+
+	if (!IS_ENABLED(CONFIG_OF) || !of_chosen)
+		return false;
+
+	prop = of_get_property(of_chosen, "smbios3-entrypoint", &len);
+	if (!prop || (len != sizeof(u32) && len != sizeof(u64)))
+		return false;
+
+	if (len == sizeof(u64))
+		addr = get_unaligned_be64(prop);
+	else
+		addr = get_unaligned_be32(prop);
+
+	p = dmi_early_remap(addr, SMBIOS3_ENTRY_POINT_SIZE);
+	if (!p)
+		return false;
+
+	memcpy_fromio(buf, p, sizeof(buf));
+	dmi_early_unmap(p, SMBIOS3_ENTRY_POINT_SIZE);
+
+	return !dmi_smbios3_present(buf);
+}
+
 static void __init dmi_scan_machine(void)
 {
 	char __iomem *p, *q;
@@ -722,6 +764,13 @@ static void __init dmi_scan_machine(void)
 			dmi_available = 1;
 			return;
 		}
+	} else if (dmi_scan_from_dt()) {
+		/*
+		 * Not booted via EFI: the bootloader may have passed the
+		 * SMBIOS3 entry point in the device tree.
+		 */
+		dmi_available = 1;
+		return;
 	} else if (IS_ENABLED(CONFIG_DMI_SCAN_MACHINE_NON_EFI_FALLBACK)) {
 		p = dmi_early_remap(SMBIOS_ENTRY_POINT_SCAN_START, 0x10000);
 		if (p == NULL)

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-dmi-smbios-from-dt-652a31f5459b

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>

