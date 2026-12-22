Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907080;
	b=kq6FOh2Ey3CdHGrLmw7SnzbxvmEwnUPAIuqvFZARSyIyZvSn5cLoDrO2W4zCrxUHqsrk
	 sArSI80rVgJAh/dE7+cIAWudZRcY/zvSleEsK6F8Rl/jbDE6/dpC8ehXiLLgGCtQ/DKQY
	 4DczrkkZEh6LahxWEb3gjVicOVd5tmCH7g62vKyLyndCCksiDxY+CUHYX7iHgkZsaB7uX
	 QJVE/bwC2eFb3B8qKhQSGg5koLSHNQscFPyGfsA0HKMO9QdbjIyTs1ZUzOEVe6QJv5EBK
	 haxNvC4t4pxtDLfEm4tSee8MPuSjBHZUeZgyTzhK8NNaVHQZ+gocj+pM58PaKY95mmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907080;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EaFEzRcWLbBZqDNqm10N8Q4O6NmDKFlgPGofgsmZit8=;
	b=4vAfCxq+d0rI23Pujf/RO4FHsdj96M7CVmgwFMWvES4ZF8KLxYO68ttZjDMp3qPXkm3Y
	 1ob5jYqrcPv7HAbOJjw5yDSJQ4DqustEzJujIYcKiJEmosLW1ANfAXGlAoHGzVqnjvghI
	 DZ8Iqf4dBu3PeGU351ENQxuMg/DUTh2Olo4Qn3V9Hy6+vb6dHMGa1lQ6t4dHQFZe75vsm
	 qdcAE1sDGCaVnKE7mWjzcKIKgBFF5IaibSSDpu3W8CJALmnnB5mehrlDgIfb1cT4Akyr/
	 /7zGKek14Mte06TiqlSbCHpvo3/wtafz4in2TVGPlxbVnTvDtd0vSkuudZp5mODePVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=CN6Abn02;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F888606A337;
	Tue, 22 Dec 2026 02:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F888606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=CN6Abn02
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797907070; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=EaFEzRcWLbBZqDNqm10N8Q4O6NmDKFlgPGofgsmZit8=;
	b=CN6Abn02fyRxlGB4/uiEGtgp2AzXHLgX6vyL4GsOY20IbIy3R/hgEg9645l0XMJaY7btxvGWnhsKD2scw/5IPKAH2nG1QYOWn6tDokePXJR+M6UuYfvvrk4xizBPkCedYCFg8h6nlxsTh8kCLBQl02c9DvoKcQv47xKyaTCC7z8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436283|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.658815-0.00653276-0.334652;FP=15442640907855811444|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTJY0FZ_1797907069;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kTJY0FZ_1797907069 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:37:50 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Liu Weibin <liuwb@xiaopeng.com>,
	fangxy@xiaopeng.com,
	stable@vger.kernel.org
Subject: [PATCH v3] efi/cper: check the context information record before its size is used
Date: Tue, 22 Dec 2026 10:37:49 +0800
Message-ID: <20261222023749.299493-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082234.52772-1-zhugl3@xiaopeng.com>
References: <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Liu Weibin <liuwb@xiaopeng.com>

cper_print_proc_arm() walks the context information records of a
processor error section and takes the size of each one from the record
itself:

    for (i = 0; i < proc->context_info_num; i++) {
            int size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);

            printk("%sContext info structure %d:\n", pfx, i);
            if (len < size) {

The length that is left in the section is only compared afterwards, so a
record whose count says there is one more entry than the section holds
makes the driver read the size field past the end of the section, and the
size is then used to advance the pointer through the record.

Check that the header of the record is inside the section, and that the
register block it describes fits as well, before either is used.  The
check is done in size_t arithmetic against the length rounded down to
the 16 byte record granularity, so that the aligned size of a record is
never computed from a size that overflows the signed comparison.

Fixes: 2f74f09bce4f ("efi: parse ARM processor error")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper-arm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

v3: do the check in size_t, round the length down to the record
granularity and fold the two adjacent checks into one (Priyank), which
also drops the duplicated error block (Sashiko).

Compiled in an arm64 allmodconfig build, zero warnings.  Exercised
with a userspace replica of the loop under ASan, with the records in a
heap block of exactly their declared length: a record header that lies
past the end of the section is a heap overflow on the current code and
is rejected here, and a size of 0x7ffffff8 with a matching length makes
the current code's ALIGN() wrap to a negative value and dump from beyond
the block, which is rejected here as well; the new check was compared
against a size_t computation of the aligned record size for every length
up to 1024 and thirteen sizes without a difference.  Records that fit,
including one that fills the section exactly, are still printed.
Requires a firmware-generated APEI record with an ARM processor error
section; not exercised at runtime.

diff --git a/drivers/firmware/efi/cper-arm.c b/drivers/firmware/efi/cper-arm.c
index b21cb1232..6cb8645b5 100644
--- a/drivers/firmware/efi/cper-arm.c
+++ b/drivers/firmware/efi/cper-arm.c
@@ -313,14 +313,18 @@ void cper_print_proc_arm(const char *pfx,
 	ctx_info = (struct cper_arm_ctx_info *)err_info;
 	max_ctx_type = ARRAY_SIZE(arm_reg_ctx_strs) - 1;
 	for (i = 0; i < proc->context_info_num; i++) {
-		int size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
+		size_t size;
 
 		printk("%sContext info structure %d:\n", pfx, i);
-		if (len < size) {
+		if (len < ALIGN(sizeof(*ctx_info), 16) ||
+		    ctx_info->size > ALIGN_DOWN(len, 16) - sizeof(*ctx_info)) {
 			printk("%ssection length is too small\n", newpfx);
-			printk("%sfirmware-generated error record is incorrect\n", pfx);
+			printk("%sfirmware-generated error record is incorrect\n",
+			       pfx);
 			return;
 		}
+		size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
+
 		if (ctx_info->type > max_ctx_type) {
 			printk("%sInvalid context type: %d (max: %d)\n",
 				newpfx, ctx_info->type, max_ctx_type);
-- 
2.43.0

