Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122718;
	b=DSQyxDN1exIEIB8gTHLmxf7+RTo9v5NC42HaFXpBedsQ75wa9hqtCA5OlmH36z8aSsx2
	 +dkLrO5I0eOiHT471eo+xen9NqeaRZNbkuUmcNsgk5a0ZH8cpUYcVwOtDShP0tzMMULRI
	 Dg1JggbFu32Izw+cNljEVxsZAw0emFzVEfsByBBrg1Qac9BCYkLNLBKtVfrg7oFbG2qO4
	 AMz7VDd6jv+fHr/LJzUV/svgQ3sziuaMxCNBRjVd8gg+yw8ttcRA39c+6/DmGsL4YyAZH
	 yzWXIg3u1VnymeWkEmklVgiw5TyQQOEVK+ozUwUPLZSclqRmExt5P+kj2XTHYCxCGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=xRiVWgCvMWHyyBQcQUjU4o9BXAbWk8YX95M9kKbF/RE=;
	b=mj1EuuArUltjA0z8D/NDB99+zCce1Xg7yYvF3M+yfdZPAP4c94rQeOLDEhYZYCMF7bJe
	 foLpT0+5zXg6HesyuTUVjqkyjqiXd4+e3S5Og353lwtGMBp4m0FOv7OGphrDFGkHrRzMD
	 N6PfcuHbqfHp+Pi41m3MkUUi299NXYgyXAwIZe8+L4XBB7rr2SLUw4hNOA6fxqVAE97y7
	 KfDrZckY1Gk4fj3WRK2HjD+XFQZqPV2CeEnElgBortd2jCnuTRdzUk1bxyuW1U42EHMyk
	 XeZOP5L4JzW+8Sk0NfyEGgDZCtbs/hlpfq7GVe55SE0dfoDW8WVvLFujlf+CAd6xitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dAQCVmY9;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85930606A31D
	for <linux-efi@vger.kernel.org>; Sun, 13 Dec 2026 00:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85930606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dAQCVmY9
X-Envelope-To: linux-efi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vmoPyrveRyi9hIHKJCpy+uZyMWNRkd8iEuSy5KnXmkE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797122715; v=1; x=1797727515;
 b=dAQCVmY9h7jUv/YvhgoiZIHAoAhEalYJKABix1Uu41Thob9qA7pevFZu1S/hBHlwVfxkt2G+
 dcKlI7S1khvun+e67uvWBEEg4ye/u5U7aJFRlVeJV+nSyHgRibzvnU65iBwjJ2XDVNEblmRWHcT
 kyaPuMclrzVjJGjSn77opXU4=
X-Envelope-To: linux-efi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 47e0242d1df6bcb9;
	Sun, 13 Dec 2026 00:45:14 +0000
X-Mizu-Trace-ID: 47e0242d1df6bcb9
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Sat, 12 Dec 2026 16:45:07 -0800
Subject: [PATCH v2] efi: Make the runtime service timeout configurable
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
Message-Id: <20261212-efi-runtime-timeout-v2-1-3c0bfb283d85@meta.com>
X-B4-Tracking: v=1; b=H4sIAJPqHWsC/32NSw6DMAxEr4K8rqs4idLPintULIC4xQtIlQTUC
 nH3Bg7QzUhvNJ8VEkfhBPdqhciLJAlTAX2qoB/a6cUovjBopR1pIuSnYJynLCPjLmHOaM3VqEv
 HynsDpfmOJfU5Vh9N4UFSDvF7nCy0u//3FkLCvlPWebI3p0w9cm7PfRih2bbtB9mX/su1AAAA
To: Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Breno Leitao <leitao@debian.org>, Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-efi@vger.kernel.org, 
 Atish Patra <atishp@meta.com>
X-Mailer: b4 0.13.0

From: Atish Patra <atishp@meta.com>

Commit 60618389de92 ("efi/runtime-wrappers: bound the wait for EFI runtime
service calls") added a fix timeout of 120s for EFI runtime service calls
assuming firmware wedged and disables it until next boot.
However, we found that some firmware updates legitimately take longer
sometimes on Nvidia Grace systems with AMI firmware. The SetVariable()
actually takes more than 120s not the UpdateCapsule(). Here is the dmesg:

efi: EFI runtime service 7 wedged in firmware; disabling EFI runtime services

I think it is reasonable to allow the timeout to be configurable from
userspace while keeping the 2min as default. The previous conversation[1]
around this was to make it configurable only for UpdateCapsule() which
would not have helped in this case.

Thus, make the timeout configurable for every service so that the userpsace
can choose it accordingly.

Link: https://lore.kernel.org/20260903113238.2291844-1-yeoreum.yun@arm.com/ [1]
Signed-off-by: Atish Patra <atishp@meta.com>
---
We are already following up with Nvidia about this to investigate why
does a SetVariable takes more than 120s during firmware upgrade.
---
Changes in v2:
- Addressed Sashiko's comment to enable the flag only when native runtime is setup. 
- Link to v1: https://lore.kernel.org/r/20261211-efi-runtime-timeout-v1-1-cb046d149603@meta.com
---
 Documentation/ABI/testing/sysfs-firmware-efi | 10 ++++++
 drivers/firmware/efi/efi.c                   | 54 ++++++++++++++++++++++++++++
 drivers/firmware/efi/runtime-wrappers.c      | 12 ++-----
 include/linux/efi.h                          |  2 ++
 4 files changed, 69 insertions(+), 9 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-firmware-efi b/Documentation/ABI/testing/sysfs-firmware-efi
index 927e362d49747..b2838fa6b1d58 100644
--- a/Documentation/ABI/testing/sysfs-firmware-efi
+++ b/Documentation/ABI/testing/sysfs-firmware-efi
@@ -43,3 +43,13 @@ Contact:	Gerd Hoffmann <kraxel@redhat.com>, linux-efi@vger.kernel.org
 Description:	Displays the content of the OVMF debug log buffer.  The file is
 		only present in case the firmware supports logging to a memory
 		buffer.
+
+What:		/sys/firmware/efi/runtime_timeout
+Date:		December 2026
+Contact:	linux-efi@vger.kernel.org
+Description:	Number of seconds the kernel waits for an EFI runtime service
+		call to return before declaring the firmware wedged and
+		disabling EFI runtime services until the next boot. The
+		default is 120. If a firmware update can legitimately take
+		longer, the update tool may raise it accordingly. Writing 0
+		removes the limit. Non-zero values below 120 are rejected.
diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index daf578d9a328c..14e006fb1bdbd 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -74,6 +74,23 @@ struct mm_struct efi_mm = {
 
 struct workqueue_struct *efi_rts_wq;
 
+/*
+ * Upper bound on how long we wait for a single EFI runtime service call to
+ * finish before declaring firmware wedged, in jiffies. The default bounds
+ * a reasonable userspace wait time. The firmware updates that legitimately
+ * take longer can raise it, or remove the bound, through
+ * /sys/firmware/efi/runtime_timeout.
+ */
+#define EFI_RTS_TIMEOUT		(120 * HZ)
+unsigned long efi_rts_timeout = EFI_RTS_TIMEOUT;
+
+/*
+ * Set by efi_native_runtime_setup(). Paravirt (Xen) and x86 mixed mode
+ * install runtime service callbacks that bypass efi_rts_wq, and with it
+ * efi_rts_timeout.
+ */
+bool efi_rts_native __initdata;
+
 static bool disable_runtime = IS_ENABLED(CONFIG_EFI_DISABLE_RUNTIME);
 static int __init setup_noefi(char *arg)
 {
@@ -156,11 +173,43 @@ static ssize_t fw_platform_size_show(struct kobject *kobj,
 	return sysfs_emit(buf, "%d\n", efi_enabled(EFI_64BIT) ? 64 : 32);
 }
 
+static ssize_t runtime_timeout_show(struct kobject *kobj,
+				    const struct kobj_attribute *attr, char *buf)
+{
+	unsigned long timeout = READ_ONCE(efi_rts_timeout);
+
+	return sysfs_emit(buf, "%lu\n", timeout == MAX_SCHEDULE_TIMEOUT ? 0 : timeout / HZ);
+}
+
+static ssize_t runtime_timeout_store(struct kobject *kobj,
+				     const struct kobj_attribute *attr,
+				     const char *buf, size_t count)
+{
+	unsigned long secs, timeout;
+	int ret;
+
+	ret = kstrtoul(buf, 10, &secs);
+	if (ret)
+		return ret;
+
+	if (!secs)
+		timeout = MAX_SCHEDULE_TIMEOUT;
+	else if (secs >= EFI_RTS_TIMEOUT / HZ && secs <= MAX_SCHEDULE_TIMEOUT / HZ)
+		timeout = secs * HZ;
+	else
+		return -EINVAL;
+
+	WRITE_ONCE(efi_rts_timeout, timeout);
+	return count;
+}
+
 extern __weak const struct kobj_attribute efi_attr_fw_vendor;
 extern __weak const struct kobj_attribute efi_attr_runtime;
 extern __weak const struct kobj_attribute efi_attr_config_table;
 static const struct kobj_attribute efi_attr_fw_platform_size =
 	__KOBJ_ATTR_RO(fw_platform_size);
+static const struct kobj_attribute efi_attr_runtime_timeout =
+	__KOBJ_ATTR_RW_MODE(runtime_timeout, 0644);
 
 static const struct attribute *const efi_subsys_attrs[] = {
 	&efi_attr_systab.attr,
@@ -537,6 +586,11 @@ static int __init efisubsys_init(void)
 			pr_warn("unable to register efi dynamic sysfs interface\n");
 	}
 
+	if (efi_rts_wq && efi_rts_native) {
+		if (sysfs_create_file(efi_kobj, &efi_attr_runtime_timeout.attr))
+			pr_warn("unable to register runtime_timeout sysfs interface\n");
+	}
+
 	if (efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE |
 				      EFI_RT_SUPPORTED_GET_NEXT_VARIABLE_NAME)) {
 		error = generic_ops_register();
diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
index eea4f32e64741..91f0c6bc2d1a5 100644
--- a/drivers/firmware/efi/runtime-wrappers.c
+++ b/drivers/firmware/efi/runtime-wrappers.c
@@ -118,14 +118,6 @@ union efi_rts_args {
 
 struct efi_runtime_work efi_rts_work;
 
-/*
- * Upper bound on how long we wait for a single EFI runtime service
- * call to finish before declaring firmware wedged. Chosen to be longer
- * than any plausible legitimate call (including UpdateCapsule on slow
- * SPI-NOR) while still bounding userspace wait time.
- */
-#define EFI_RTS_TIMEOUT		(120 * HZ)
-
 /*
  * Set when __efi_queue_work() gives up waiting for a call that is wedged in
  * firmware. EFI runtime services are disabled for good at that point.
@@ -406,7 +398,7 @@ static efi_status_t __efi_queue_work(enum efi_rts_ids id,
 	}
 
 	if (!wait_for_completion_timeout(&efi_rts_work.efi_rts_comp,
-					 EFI_RTS_TIMEOUT)) {
+					 READ_ONCE(efi_rts_timeout))) {
 		pr_err("EFI runtime service %d wedged in firmware; disabling EFI runtime services\n",
 		       id);
 		WRITE_ONCE(efi_rts_abandoned, true);
@@ -697,6 +689,8 @@ void __init efi_native_runtime_setup(void)
 #if IS_ENABLED(CONFIG_LKDTM)
 	efi.lkdtm_rt_test		    = efi_lkdtm_rt_test;
 #endif
+
+	efi_rts_native = true;
 }
 
 #ifdef CONFIG_ACPI_PRMT
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 3ac5befcfbc05..2d4e3a0d22de9 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1299,6 +1299,8 @@ extern struct efi_runtime_work efi_rts_work;
 
 /* Workqueue to queue EFI Runtime Services */
 extern struct workqueue_struct *efi_rts_wq;
+extern unsigned long efi_rts_timeout;
+extern bool efi_rts_native;
 
 void __noreturn efi_rts_park_worker(void);
 

---
base-commit: 3761befb80e3ddb736357aee306e09410a97faef
change-id: 20261211-efi-runtime-timeout-438307be0dd3

Best regards,
-- 
Atish Patra <atishp@meta.com>

