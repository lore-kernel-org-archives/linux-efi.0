Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236563;
	b=OPyDEa58zyAZjKoRFe12CzlbsKrTbbzSJ/QDUH9sOeLlSELtte9R9x/iaD+UBsx7F30I
	 ZN+QhKJRBhl627dJfQ/E78z2eXN7zvkXLABFnh2tfblMy5z5npPr7m8Z1xOBzd4X6WSS/
	 2+ggoibBtYXYsI+KNKpSNEZIphCZN9WqoagIIax06olbx1B6KZvg2iDKGu+ZbUX9vBKg9
	 OYXGd9dWeekd4ptEvQ+c663G3vr+Wj0hECoDwfs+jqiOv4cd9HdZXeTMGbQkty1NJJZqZ
	 /8AMXwl11HImAuY3KeOSVo0Ooo0hBev4lUZPNAQCQI3IR6S57oxBlR04b9FDcllAzfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236563;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lwSdf9V2C7w0dg/iNCAyA7Y/39UIn2cZHMTfHvymKmQ=;
	b=Z5dsheV56iWfbmI2J5VWl1F6KHO+4DIeO46NEVeOLyDESl+EnYIUJ64QdhvbnZchdEZ2
	 RSlAryYGyKAgGncIXs/shh7aMzADiI8LYgcH7N6eN/d94jIfAWvEB898/3XUCdk9/yEw/
	 WsjJBX/53eq5MV+iOzo7vcWgaHDXa9QNpmwE10Jem4saGcSL2phne3Zjubz/Z5GSJ6E2E
	 NJzSqRGgVLLFhZsatSNUJ6zTbZJn168HNNmSvGiEHnGDNedC9qs0TURFLmfW8SH1lVq2m
	 MEhSI1AMx1GiEg806jbVvpNJ/8lDYBRaqz1N71m6Mn4WTUeiwdp62J9dqUpSE1SbUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=mrJXF8F6;
	arc=none smtp.remote-ip=115.124.28.171
Received: from out28-171.mail.aliyun.com (out28-171.mail.aliyun.com [115.124.28.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8120606A6AC;
	Mon, 14 Dec 2026 08:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8120606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=mrJXF8F6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236555; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lwSdf9V2C7w0dg/iNCAyA7Y/39UIn2cZHMTfHvymKmQ=;
	b=mrJXF8F6Pjl4szcqX+K7uR/RTfLxirqwfrVSMhm+w6CZyAX1S3Lxr3xOCz31xqkZaqfMBGmEwmWLRcvL6LEaMViafGNDjSo3cZbXXOKBiUY+BDWXs1/j4JYgMamXRgooFYdRI/EUjzKWOMsK9FWxVhKcQLN8hw9E6qTaJYOgR8A=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436437|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.314742-0.00604222-0.679216;FP=16593029111919269744|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kNLK1JN_1797236554;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNLK1JN_1797236554 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:34 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] efi/cper: check the context information record before its size is used
Date: Mon, 14 Dec 2026 16:22:34 +0800
Message-ID: <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
References: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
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
register block it describes fits as well, before either is used.

Fixes: 2f74f09bce4f ("efi: parse ARM processor error")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper-arm.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

Print the record with printk(), as the rest of the function does, so that
the log level of the caller is kept, and print the header of the record
before checking its length.  Add the Fixes tag.

Compiled in an arm64 allmodconfig build (zero warnings).  Requires a firmware-generated APEI record with an ARM processor error section; not exercised at runtime.

diff --git a/drivers/firmware/efi/cper-arm.c b/drivers/firmware/efi/cper-arm.c
index b21cb1232..6404646e8 100644
--- a/drivers/firmware/efi/cper-arm.c
+++ b/drivers/firmware/efi/cper-arm.c
@@ -313,9 +313,18 @@ void cper_print_proc_arm(const char *pfx,
 	ctx_info = (struct cper_arm_ctx_info *)err_info;
 	max_ctx_type = ARRAY_SIZE(arm_reg_ctx_strs) - 1;
 	for (i = 0; i < proc->context_info_num; i++) {
-		int size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
+		int size;
 
 		printk("%sContext info structure %d:\n", pfx, i);
+		if (len < sizeof(*ctx_info) ||
+		    ctx_info->size > len - sizeof(*ctx_info)) {
+			printk("%ssection length is too small\n", newpfx);
+			printk("%sfirmware-generated error record is incorrect\n",
+			       pfx);
+			return;
+		}
+
+		size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
 		if (len < size) {
 			printk("%ssection length is too small\n", newpfx);
 			printk("%sfirmware-generated error record is incorrect\n", pfx);
-- 
2.43.0

