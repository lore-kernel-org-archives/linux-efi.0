Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984216;
	b=dXe8yZmSz/W36kQuoxOKavfKD5kEPMhZdDKN4yMECjuDyc4gu+oSL95kGgnASQ/pMqTm
	 L2ssCIO/pQTgSKsXt5AgLOeJkL4kb+e602KSZdl8A7z5TlMLm8A5IFXUaU9wLPtFAnTyR
	 b6aNE6wmZEs4B/ZhswJc3D1iFflkEIThqhQI5tpYukTJ76C/yGYUPOSEuRn8ooU4c3enG
	 oHZWhjTceIFLUlCxQqYepyisL4PCdSWtU+aOEbEc9SWTQGAM0DH5lobleoJXO4lO3RsAV
	 vA6LaDj50/1BY4ZS5rKoxSt1LXHMtRX/RY0rwIAwyd0M+o0JEwkTZ/k/vE6/0/OYSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984216;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDmwpHwB7nNAQkV6Crodmr0iOw+3WKWYkTZ6+0eORNE=;
	b=fBC9q39rBhIuvsf3bjiSErS/EbX+Zp0BxQxe6//yBztAfgrh02hW3Acepul5Edq6kQgD
	 BKcgZ+vweRstwBAJjwOPw5Na3aI6LlanU0o7RBHNAd9/zuS5ZTWOGruEq3eQ8eH0vW3VM
	 VIXcPUrzmXgDThBLQzjib2PQ+fSkCQa7ijnEws6Wmr8K4+cT7ZwqOarkGHcbgtgL4qSrd
	 W2C8GkYrR6cPBfsDejChF0gbP/FactDV9zwfTOPnciilXVBexxXLFp+cnHmHkD6/54yiC
	 uDChWSy+vbfWqBsnIal+bjk0MsLYGX6Fsi2Y/PB3gWTVFNIpUfcj8GGMroMLL/yslHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="hfQI/QWX";
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3698606A32D;
	Fri, 11 Dec 2026 10:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3698606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=hfQI/QWX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984206; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=zDmwpHwB7nNAQkV6Crodmr0iOw+3WKWYkTZ6+0eORNE=;
	b=hfQI/QWXw76IUC2zUZIuy3B/5/64p1q3dM1vNZxmloBrNKEUmpOAjNIFWThf4455RcvtiyCKrRELFSKFrdf0Wq++ITkjYxu8NKCvoU012wNRzF/OWEWVzSldXOytI9IPJG8hsq5N21X4PZaN2o2NMl3LntAEMstMHou8oC9l57k=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436329|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.165291-0.00642883-0.82828;FP=16593311274627617652|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLYQ7N8_1796984205;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYQ7N8_1796984205 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:46 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: guozh23@xiaopeng.com,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] efi/cper: check the context information record before its size is used
Date: Fri, 11 Dec 2026 18:16:45 +0800
Message-ID: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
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

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/cper-arm.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires a firmware-generated CPER record with a context information section; not exercised at runtime.
diff --git a/drivers/firmware/efi/cper-arm.c b/drivers/firmware/efi/cper-arm.c
index b21cb1232d82..42bfa4f23dd6 100644
--- a/drivers/firmware/efi/cper-arm.c
+++ b/drivers/firmware/efi/cper-arm.c
@@ -313,8 +313,17 @@ void cper_print_proc_arm(const char *pfx,
 	ctx_info = (struct cper_arm_ctx_info *)err_info;
 	max_ctx_type = ARRAY_SIZE(arm_reg_ctx_strs) - 1;
 	for (i = 0; i < proc->context_info_num; i++) {
-		int size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
+		int size;
 
+		if (len < sizeof(*ctx_info) ||
+		    ctx_info->size > len - sizeof(*ctx_info)) {
+			pr_err("%ssection length is too small\n", newpfx);
+			pr_err("%sfirmware-generated error record is incorrect\n",
+			       pfx);
+			return;
+		}
+
+		size = ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
 		printk("%sContext info structure %d:\n", pfx, i);
 		if (len < size) {
 			printk("%ssection length is too small\n", newpfx);
-- 
2.50.1

