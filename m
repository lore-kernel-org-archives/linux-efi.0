Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984214;
	b=CkcJhEJkEXX6fc5zDEsLrTPqlKITRKSJwjEPUhqxjEdjQlCcqa/lhgXFCbtqJdDsSGi6
	 mt+N0MBqPtvsmJ8dcT2v+WMuzseJ//sOEluFr59rf59PlO8rQ4PpwBgMxK4++oex/1J2P
	 CfOyQhf88jIuwDsvrFyLRiw9qJuVUzKtUTmKBvSk5GBmkWx7pDxFVjNBL/qIHlg/SsWOf
	 y5y81uTDEHzX6DhQCd3ituEDoqX6sVYdyqMtj7g4W9ZILVrqq+9q7VIyunhNG3dhfjEzo
	 CYzqG/pCAJ8pzbdj8DvtS4Y0JnWMO+7HKABSFeRMY3npM9Ymyr1/WsnRpaRHNPwnE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984214;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgPUd8yeLnX0bhoAlzNyCsz4g/a2iz1Y2YLP7qNPEXw=;
	b=jtMyhE/10lSQFXuxox1awiBwkkA/rbVsmeuCNJJp4lonOwam+WNxGAKVckX7qvtiEZ0K
	 PDF4Wz5PENHUMq8+wIwCzGF/Oq3UR253qwSe8ph3k5HlWfXe+ZnhRhk89JBCymemqh9m0
	 MLXSx40Szeqa5YlMhq8xxNW6A40YQFzFQDvcmrNS/G647OC+MkjU93YXRzj09VyielJhz
	 ixkiM/XFUMM0+8/G6bJdjiwCQWnFxnmzs3f61GrJT7yVSN3CgOfciNuh2KU8lP7twKeXY
	 nZIGMAK7UGS2WONTBGrRsbUeaBT6vxU3rkBSJgodTHuQml57AYiY6TSdmZcRH8QrkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=o3m0M2AV;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E542606A338;
	Fri, 11 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E542606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=o3m0M2AV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984205; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WgPUd8yeLnX0bhoAlzNyCsz4g/a2iz1Y2YLP7qNPEXw=;
	b=o3m0M2AVyZ8VSmMJH2nwHGi052f5jNBZ7KxnV+G182w7MrqiwvXmr9W+ayzXWIQDelv27Do661GZ6HnzeoH9RDknQS6d2mYemd+1G8uMUoGPHtCeWiVTgdj2faoM8AhrEF4Q1MNPlmsRqH8EJajxLuEw5/zofFIpWcuMKCPXXpk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00723854-0.000738199-0.992023;FP=9181831047864194163|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLVQunz_1796984204;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLVQunz_1796984204 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:44 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: guozh23@xiaopeng.com,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] efi/cper: bound the CXL protocol error dump by the section length
Date: Fri, 11 Dec 2026 18:16:44 +0800
Message-ID: <20261211101644.1859654-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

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
gets, and refuse to dump either part when it does not fit.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper.c     |  3 ++-
 drivers/firmware/efi/cper_cxl.c | 13 ++++++++++++-
 include/linux/cper.h            |  3 ++-
 3 files changed, 16 insertions(+), 3 deletions(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires a firmware-generated CPER record with a CXL protocol error section; not exercised at runtime.
diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..b303afa37abc 100644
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
index 8a7667faf953..1b2ca7417df6 100644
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
 
+		if (prot_err->dvsec_len > length - sizeof(*prot_err)) {
+			pr_info("%ssection length is too small\n", pfx);
+			return;
+		}
+
 		pr_info("%s CXL DVSEC:\n", pfx);
 		print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, (prot_err + 1),
 			       prot_err->dvsec_len, 0);
@@ -133,6 +139,11 @@ void cxl_cper_print_prot_err(const char *pfx,
 		size_t size = sizeof(*prot_err) + prot_err->dvsec_len;
 		struct cxl_ras_capability_regs *cxl_ras;
 
+		if (size > length || length - size < sizeof(*cxl_ras)) {
+			pr_info("%ssection length is too small\n", pfx);
+			return;
+		}
+
 		pr_info("%s Error log length: 0x%04x\n", pfx, prot_err->err_len);
 
 		pr_info("%s CXL Error Log:\n", pfx);
diff --git a/include/linux/cper.h b/include/linux/cper.h
index 440b35e459e5..8665620f0b6a 100644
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
2.50.1

