Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236566;
	b=Xl+wJh0NDOSa+tPaBIAE84+QAgUiyAtSlUlQcssd9bzQL+olp8ar3QExRjiO1F4VQvS2
	 OmDwUSXpJVn4ibAMVbdbVXzwzacs4Kpw3jZlYoDcNMYBXFIC7cmrRXlgB0IE1WlrtnZIk
	 /1+hju7lgaIlKIcG9Ul/haVmQhb1kMGMVQoPKGndhb3PmiBJX+c9K8ajCcPWlGQTYeKat
	 DxjYp2Fv3edFmY8EgQslKbTPi54Buc2+NayG87ThUDNHCKIi6oIs90PZAzTMkSp8FmEHX
	 nGe8HO1G3mJX+xiB4/kXSANC/vJFp5msFa+lOWYqMiuUceLwqZC+t2W+OOPlorhGQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236566;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQZ/jorCwkwjUa8jXcJA9GWKsXBjE7QrEnvKMyscj98=;
	b=J7i/htMJheyY/3gE/2+1jzc0UGubgidBgWoEVYwi4R1SiM8oRDZZ9ZPuh6yqusAvYcJB
	 A/qaBM5Fen4C5ywlJA3fIlWx/1WQGEsy9u0wTG/eMpqgJlvQ1Mzv+Hh/mq158wCMMww4e
	 PHpOCnPDSkTywNY9BFxvapeEiXulEj0I9KxAFMjrJ0Be/kTHLgH9RCTYS7Sr0/9+yhBZK
	 XbJc7u6dvHujYTJ7rDWAq5pieqrxfRxnjbLWZNxOq9JQIzzVBTCzgNYvFvngr7VUeWO3J
	 DQWSDLegWhPaMY+fAK8AybeHglEn3wZx2jJlLlaQfllwZ+qokTSQkjVoCytUsAJaAAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=b25BSE2C;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE5E606A6B7;
	Mon, 14 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE5E606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=b25BSE2C
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236555; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WQZ/jorCwkwjUa8jXcJA9GWKsXBjE7QrEnvKMyscj98=;
	b=b25BSE2C9NYdJrAoYekV/njV5SigvBDQAYTzoKGAl8vE5qZOck95u1sNMd2eKsrOJXFDiOWmFqJgxq+vUf8oeJzeDJtARYzoSUpOhm811q5VO8dXTO3RbuF1MWskC84Pm/TeMu6Ud2lvJe8be9aKmxQD0Wre4IRO4xRp2IyUkrM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00834095-0.000759302-0.9909;FP=9186339045521331835|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kNNWni4_1797236555;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNNWni4_1797236555 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:35 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] efi/cper: bound the CXL protocol error dump by the section length
Date: Mon, 14 Dec 2026 16:22:35 +0800
Message-ID: <20261214082235.52793-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101644.1859654-1-zhugl3@xiaopeng.com>
References: <20261211101644.1859654-1-zhugl3@xiaopeng.com>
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
gets, and refuse to dump either part when it does not fit.

Fixes: abdbf1a25daf ("efi/cper, cxl: Decode CXL Protocol Error Section")
Fixes: 2fb6999dd06f ("efi/cper, cxl: Decode CXL Error Log")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper.c     |  3 ++-
 drivers/firmware/efi/cper_cxl.c | 13 ++++++++++++-
 include/linux/cper.h            |  3 ++-
 3 files changed, 16 insertions(+), 3 deletions(-)

Add the Fixes tags.  No change to the code.

Compiled in x86-64 and arm64 allmodconfig builds (zero warnings).  Requires a firmware-generated CPER record with a CXL protocol error section; not exercised at runtime.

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
index 8a7667faf..1b2ca7417 100644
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

