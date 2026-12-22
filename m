Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907073;
	b=0opGfmrYQyqnplC2X4gn7UEnloiYztPLlUxstRMILDc3SGRZPDcPVz9dWQ8LwuhdEd/q
	 DVb3QJ8KAnzF3cDIF0GKo3FZh1lNHHfMogf/fSQVhTFcxItVdRgcS3BFLGzvJCdhNW66H
	 sXvMGjuOryQfYsQy5aY7SO+A7WyDHCWZoXkCk4sMgUwho61mDQeXPFwDWXSIMy3zajiCU
	 DLPTUYJu8DCvaCO0pYgd7jl02VUgYreQHeX6FKabC9Ty+Y4xg2AMLZGMglmfXXNU5REaF
	 XCEQrZOkCyrMJEUoQRzBg7mcxFNkw7hz9kWRXPb8ih2Qnq/hohyqLb4Da2V+AqQE+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907073;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wiItCS+xRAUaIS/lNYXho8z7ggTFL5pf2h+EZRu684c=;
	b=gzw9DT4FhSCJv9740Wa+K1a07a/vG/BRh7g/0+HaEq5hQjXhINXjmwbEKiMMX3fpgxMa
	 TGLY86ozvjUQQVm+uYwv5ySHAriUufAa1tUMBYsD+9G6GqAb5RR5t+PknK4NOBBULTrst
	 /kFfwdKIeLwONEHPqVRymMCxT2je3ENjAawNy6lXaZ/THhs6jsWL828sshXLnOlqtrAGH
	 q8+zmatHuTxLpFIW2eUj/K1hH9gVMTp7uSrh3sIOYhLMHYlOsEP6LvGQr8DDCNlnPcNny
	 rR2fciuJovINpe/CstOs1rnEuSGRfQv5Tmu+g9Rg3ioytKWjOdIeQhjcxzpX+FlknJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=fvG4XrUI;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8DD606A333;
	Tue, 22 Dec 2026 02:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=fvG4XrUI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797907069; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wiItCS+xRAUaIS/lNYXho8z7ggTFL5pf2h+EZRu684c=;
	b=fvG4XrUIY3BGgteBBOCLRfRBlthzw+iedb/xr0dh//loJMmKrvjAsQ6vsCYHg2XTe2JjkIsSUyzlkSJUbv7gemm7MovoR022CUVcwosMqP8sar8rnym6ZIU0PQM/y7/Ge6kQQIHmBABOm1+40gdf2Xe+TB0Y+5KDL32BeoBh560=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.00522078-0.000275444-0.994504;FP=13798020593927968371|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTCo-cL_1797907068;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kTCo-cL_1797907068 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:37:49 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Liu Weibin <liuwb@xiaopeng.com>,
	guozh23@xiaopeng.com,
	stable@vger.kernel.org
Subject: [PATCH v3] efi/cper: bound the CXL protocol error dump by the section length
Date: Tue, 22 Dec 2026 10:37:48 +0800
Message-ID: <20261222023748.299461-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082235.52793-1-zhugl3@xiaopeng.com>
References: <20261214082235.52793-1-zhugl3@xiaopeng.com>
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

cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
protocol error section, taking both sizes from the section itself:

    print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, (prot_err + 1),
                   prot_err->dvsec_len, 0);
    ...
    size_t size = sizeof(*prot_err) + prot_err->dvsec_len;
    cxl_ras = (struct cxl_ras_capability_regs *)((long)prot_err + size);

The caller only checks that the section holds the fixed part of the
record, and the function is not told how long the section is, so a record
that declares a DVSEC longer than the section makes the log dump read past
the end of the section, and the error log is then read through a pointer
that is outside of it as well.

Pass the length of the section to the printer, as the ARM printer already
gets, and refuse to dump either part when it does not fit.  The error log
is also refused when the length the record gives for it is shorter than
the RAS registers it is printed from, and those registers are copied out
of the record before they are read, as the record is packed and they can
start at an unaligned offset.

Fixes: abdbf1a25daf ("efi/cper, cxl: Decode CXL Protocol Error Section")
Fixes: 2fb6999dd06f ("efi/cper, cxl: Decode CXL Error Log")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper.c     |  3 ++-
 drivers/firmware/efi/cper_cxl.c | 35 ++++++++++++++++++++++-----------
 include/linux/cper.h            |  3 ++-
 3 files changed, 28 insertions(+), 13 deletions(-)

v3: also check err_len against the size of the RAS registers, compare
sizeof(*prot_err) + dvsec_len with the section length directly instead of
relying on the caller for the subtraction, and copy the registers out
before reading them instead of reading them through a pointer at an
arbitrary offset (Priyank).

Compiled in an arm64 allmodconfig build, zero warnings.  Exercised
with a userspace replica of the DVSEC and error log paths under ASan and
UBSan, with the section in a heap block of exactly its declared length: a
DVSEC longer than the section and an error log that ends inside the RAS
registers are heap overflows on the current code and are rejected here,
a padded section with err_len of zero is rejected here as well, and a
five byte DVSEC that puts the registers on an odd offset is a misaligned
load on the current and the previous version and reads fine from the
copy here; a DVSEC that fits and an error log that fits are still dumped.
Requires a firmware-generated APEI record with a CXL Protocol Error
section; not exercised at runtime.

diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3..b303afa37 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -712,7 +712,8 @@ cper_estatus_print_section(const char *pfx, struct acpi_hest_generic_data *gdata
 
 		printk("%ssection_type: CXL Protocol Error\n", newpfx);
 		if (gdata->error_data_length >= sizeof(*prot_err))
-			cxl_cper_print_prot_err(newpfx, prot_err);
+			cxl_cper_print_prot_err(newpfx, prot_err,
+						gdata->error_data_length);
 		else
 			goto err_section_too_small;
 	} else {
diff --git a/drivers/firmware/efi/cper_cxl.c b/drivers/firmware/efi/cper_cxl.c
index 8a7667faf..1f579b9dd 100644
--- a/drivers/firmware/efi/cper_cxl.c
+++ b/drivers/firmware/efi/cper_cxl.c
@@ -22,7 +22,8 @@ static const char * const prot_err_agent_type_strs[] = {
 };
 
 void cxl_cper_print_prot_err(const char *pfx,
-			     const struct cxl_cper_sec_prot_err *prot_err)
+			     const struct cxl_cper_sec_prot_err *prot_err,
+			     u32 length)
 {
 	if (prot_err->valid_bits & PROT_ERR_VALID_AGENT_TYPE)
 		pr_info("%s agent_type: %d, %s\n", pfx, prot_err->agent_type,
@@ -124,6 +125,11 @@ void cxl_cper_print_prot_err(const char *pfx,
 	if (prot_err->valid_bits & PROT_ERR_VALID_DVSEC) {
 		pr_info("%s DVSEC length: 0x%04x\n", pfx, prot_err->dvsec_len);
 
+		if (sizeof(*prot_err) + prot_err->dvsec_len > length) {
+			pr_info("%ssection length is too small\n", pfx);
+			return;
+		}
+
 		pr_info("%s CXL DVSEC:\n", pfx);
 		print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, (prot_err + 1),
 			       prot_err->dvsec_len, 0);
@@ -131,26 +137,33 @@ void cxl_cper_print_prot_err(const char *pfx,
 
 	if (prot_err->valid_bits & PROT_ERR_VALID_ERROR_LOG) {
 		size_t size = sizeof(*prot_err) + prot_err->dvsec_len;
-		struct cxl_ras_capability_regs *cxl_ras;
+		struct cxl_ras_capability_regs cxl_ras;
+
+		if (size > length || length - size < sizeof(cxl_ras) ||
+		    prot_err->err_len < sizeof(cxl_ras)) {
+			pr_info("%ssection length is too small\n", pfx);
+			return;
+		}
 
 		pr_info("%s Error log length: 0x%04x\n", pfx, prot_err->err_len);
 
 		pr_info("%s CXL Error Log:\n", pfx);
-		cxl_ras = (struct cxl_ras_capability_regs *)((long)prot_err + size);
+		/* the record is packed, copy it out before reading it */
+		memcpy(&cxl_ras, (const u8 *)prot_err + size, sizeof(cxl_ras));
 		pr_info("%s cxl_ras_uncor_status: 0x%08x", pfx,
-			cxl_ras->uncor_status);
+			cxl_ras.uncor_status);
 		pr_info("%s cxl_ras_uncor_mask: 0x%08x\n", pfx,
-			cxl_ras->uncor_mask);
+			cxl_ras.uncor_mask);
 		pr_info("%s cxl_ras_uncor_severity: 0x%08x\n", pfx,
-			cxl_ras->uncor_severity);
+			cxl_ras.uncor_severity);
 		pr_info("%s cxl_ras_cor_status: 0x%08x", pfx,
-			cxl_ras->cor_status);
+			cxl_ras.cor_status);
 		pr_info("%s cxl_ras_cor_mask: 0x%08x\n", pfx,
-			cxl_ras->cor_mask);
+			cxl_ras.cor_mask);
 		pr_info("%s cap_control: 0x%08x\n", pfx,
-			cxl_ras->cap_control);
+			cxl_ras.cap_control);
 		pr_info("%s Header Log Registers:\n", pfx);
-		print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, cxl_ras->header_log,
-			       sizeof(cxl_ras->header_log), 0);
+		print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, cxl_ras.header_log,
+			       sizeof(cxl_ras.header_log), 0);
 	}
 }
diff --git a/include/linux/cper.h b/include/linux/cper.h
index 440b35e45..8665620f0 100644
--- a/include/linux/cper.h
+++ b/include/linux/cper.h
@@ -610,6 +610,7 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus);
 
 struct cxl_cper_sec_prot_err;
 void cxl_cper_print_prot_err(const char *pfx,
-			     const struct cxl_cper_sec_prot_err *prot_err);
+			     const struct cxl_cper_sec_prot_err *prot_err,
+			     u32 length);
 
 #endif
-- 
2.43.0

