Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017491;
	b=3pDjXWFQwZIFSKiXhXWITlKuL2EidF6pS0tkqjRIQ59j5TmbnXuYUblGe6zDcLyrHnJs
	 a31dz4b4e7HES8WFLgka3fuY7OHXbb4WVh2JvMeJCMU5nYOkPoioICiqkJ7Uv94R6MOTN
	 JLasEfnPsa5iVRopXdn+jMZnpm9R7qaZIGe7R0XUG90VKkrdrV61qXcJ0N/1e3p6Y5kM8
	 63QcwPb5W9WhesolI7MUiEbafxyIA1sU1u5FcY6JtEEQVRmAFVOsJ1A3LwlbmuBKo8LjF
	 OzOBzl9FwgFMbOCuCrKPqIypQieOBA9LAwtFTAsuwXKhYhL4QdxeEPiGhFfusvMqSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017491;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=e/orBAlJ/fpQEDBrggCJIdIhKb7v6Psw0jXwop0VYn4=;
	b=IUdM7ROszg/H0goD7qi6fGs47JlQTEfq360OmjmmH4sJCSPxjHrBGjDMe6JZKIsI2RNE
	 /O8aSaUHA6QXO9xpdOk2XFdJdcSFyuwj6x1puHfvNuPsCgytw57SdPUZLIUQv8cLeB1qM
	 A5xB2AAb30w6w2KPl+Le57mxM6VKfSSNpuw+1bCs589l7V87QXhk0/gFmevvfau8S1n13
	 lOxcT4LGcAaqVD6DmExkinhKebJHy3MwWL5nXpdi/oaHnJtC2vJLqh/0XRL8II5AuiHoX
	 3z1Vo8mdBMjhclMqOxWuctcqHNR4JwmZsW/ROK9ah07UpWS7RcJxe0CBVM1kpy3/9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="XKI/NP1x";
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BBC606A33F
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 19:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BBC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XKI/NP1x
X-Envelope-To: linux-efi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3q14z+VEKVou3mnZMcDi5OU9LWQwQJ+HETCO7XbfP8c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017489; v=1; x=1797622289;
 b=XKI/NP1xAI1U96wEBB9iEiTd8UoweeePTTaNu5XaTPH+IQsAatWE7YSfQkqQHIGvIfaVK61o
 YZWxh7ZBf0GNPjUdyHx2tVRchlLrE28A0kHQdJsZSxnkRU0xvPF2Xe/Qyp2BBYZudxd6y5h7rQB
 DSvDZe43aH3B/82PKPXsERm0=
X-Envelope-To: linux-efi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 8f2d3e742a9a7470;
	Fri, 11 Dec 2026 19:31:29 +0000
X-Mizu-Trace-ID: 8f2d3e742a9a7470
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Fri, 11 Dec 2026 11:31:20 -0800
Subject: [PATCH] efi: Make the runtime service timeout configurable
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
Message-Id: <20261211-efi-runtime-timeout-v1-1-cb046d149603@meta.com>
X-B4-Tracking: v=1; b=H4sIAIdPHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3dS0TN2i0rySzNxUXRCRX1qia2JsYWxgnpRqkJJirATUWVAEVFU
 BNjU6trYWAIwl3vNlAAAA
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
 Documentation/ABI/testing/sysfs-firmware-efi | 10 +++++++
 drivers/firmware/efi/efi.c                   | 43 ++++++++++++++++++++++++++++
 drivers/firmware/efi/runtime-wrappers.c      | 10 +------
 include/linux/efi.h                          |  1 +
 4 files changed, 55 insertions(+), 9 deletions(-)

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
index daf578d9a328c..633361eab7140 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -74,6 +74,16 @@ struct mm_struct efi_mm = {
 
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
 static bool disable_runtime = IS_ENABLED(CONFIG_EFI_DISABLE_RUNTIME);
 static int __init setup_noefi(char *arg)
 {
@@ -156,15 +166,48 @@ static ssize_t fw_platform_size_show(struct kobject *kobj,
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
 	&efi_attr_fw_platform_size.attr,
+	&efi_attr_runtime_timeout.attr,
 	&efi_attr_fw_vendor.attr,
 	&efi_attr_runtime.attr,
 	&efi_attr_config_table.attr,
diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
index eea4f32e64741..fdf3833789d91 100644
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
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 3ac5befcfbc05..aaab68a3b3288 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1299,6 +1299,7 @@ extern struct efi_runtime_work efi_rts_work;
 
 /* Workqueue to queue EFI Runtime Services */
 extern struct workqueue_struct *efi_rts_wq;
+extern unsigned long efi_rts_timeout;
 
 void __noreturn efi_rts_park_worker(void);
 

---
base-commit: 3761befb80e3ddb736357aee306e09410a97faef
change-id: 20261211-efi-runtime-timeout-438307be0dd3

Best regards,
-- 
Atish Patra <atishp@meta.com>

