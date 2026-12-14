Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236563;
	b=yfEv5tmCh1LUXEeRcUljxb3aSrqldsOn59gq16liNi2XBxzJJzvD+W6JsAuuVkXuIXiR
	 tnI1rE//P7qu/C9Aiz4rIxJlKINPcOhqE5sFtaw2mLIqkoIaDqk/NfAUAzoIGh0JgXILn
	 D7btwXpq6Qh9jFQfVfhSSGeRzBPBBSZKJGfB0x/C2h/E1LLsLby3ll6e/uICpZtzvxTyA
	 o8D7oA0E55ypIv8MEwc18Yn1qfd0mILKppmDs53TXfULr8vGHthWesrPt6F+BeWLHXUJ3
	 xUsqpsHzLtEbCtg/UeUV4CfGxgpZ0/zD5QtaC7/HpQLgdE3u/4HEYYulE+EWLBYp2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236563;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rmc20WYuC2J2HsZyxLCY1sPGghJj5ZOtCtjp32xYY0=;
	b=u/Vj9EMeh5saRd8SFsumnz8A06o/W1u/ZCOU7tU/L2GANhqi8QFo/Gd13yCVRT53fZV2
	 oldGXvIJtDgW0iJMezIiTlbn29x1fE3JhuSQBUrv67HgGjFG6GRbZqvMTeYTAyUJ5hIT7
	 wFlGXfZ2zoShMlSoHJolzDQtpPFW1Q3uEybR7ywsKEkCfJBUjpbioPKpch1VbqmmCsJJs
	 3SN5ONEqq0x7wt50675E2HF/rlDKoFHLdYPqBDByWIwZqF6MUBXrwDmcE2n6Ahh25K8bE
	 AKv8+kHX4RJZ2xtZwlfTpIVkCDJDvYaarW3KL+ihSp3NSCaUwTIVbyUJE/xMu5/EDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=gEfA+QNr;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D01160A2622;
	Mon, 14 Dec 2026 08:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D01160A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=gEfA+QNr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236554; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+rmc20WYuC2J2HsZyxLCY1sPGghJj5ZOtCtjp32xYY0=;
	b=gEfA+QNrHpPMud7FcBxtNnFuNtzy8jINpIKjilV+lqmN/eulpz1KIfLF9LtrsmxO5hz+YKb3yU9awwIqmrkp2D4WRuAHcvhbJkm3qFrwR/bjdJCtX9QQuVzrObsibo02buRiJ8DePZWk1NeVyL78V80jC6I59WdvwUu6KR5fOJQ=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07438929|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.208981-0.0222905-0.768728;FP=2974179118099870832|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kNOIbui_1797236553;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNOIbui_1797236553 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:34 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] efi: fdtparams: reject a DT parameter with an unexpected length
Date: Mon, 14 Dec 2026 16:22:33 +0800
Message-ID: <20261214082233.52744-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101646.1859696-1-zhugl3@xiaopeng.com>
References: <20261211101646.1859696-1-zhugl3@xiaopeng.com>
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

efi_get_fdt_prop() reads a DT property as a 32 or a 64 bit value:

    prop = fdt_getprop(fdt, node, pname, &len);
    if (!prop)
            return 1;

    val = (len == 4) ? (u64)be32_to_cpup(prop) : get_unaligned_be64(prop);

Only properties of exactly four bytes take the 32 bit path, everything
else is read as eight bytes, so a property that is shorter than that, be
it written by hand in a board file or the result of a truncated blob, is
read past its end.

Refuse a property whose length is neither of the two, and report it once:
the caller only says that a property is missing when it really is.

Fixes: e457ed516a67 ("efi/arm: Rewrite FDT param discovery routines")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/fdtparams.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

Return a distinct error for a malformed property so that the caller no
longer follows the length error with "Can't find property in DT", and
add the Fixes tag.

Compiled in an arm64 allmodconfig build (zero warnings).  Requires a device tree with UEFI parameters supplied by firmware; not exercised at runtime.

diff --git a/drivers/firmware/efi/fdtparams.c b/drivers/firmware/efi/fdtparams.c
index b815d2a75..ef55ba482 100644
--- a/drivers/firmware/efi/fdtparams.c
+++ b/drivers/firmware/efi/fdtparams.c
@@ -68,6 +68,12 @@ static int __init efi_get_fdt_prop(const void *fdt, int node, const char *pname,
 	if (!prop)
 		return 1;
 
+	if (len != 4 && len != 8) {
+		pr_err("DT property '%s' has an unexpected length %d\n",
+		       pname, len);
+		return -EINVAL;
+	}
+
 	val = (len == 4) ? (u64)be32_to_cpup(prop) : get_unaligned_be64(prop);
 
 	if (size == 8)
@@ -85,7 +91,7 @@ u64 __init efi_get_fdt_params(struct efi_memory_map_data *mm)
 {
 	const void *fdt = initial_boot_params;
 	unsigned long systab;
-	int i, j, node;
+	int i, j, node, ret;
 	struct {
 		void	*var;
 		int	size;
@@ -115,9 +121,12 @@ u64 __init efi_get_fdt_params(struct efi_memory_map_data *mm)
 		for (j = 0; j < ARRAY_SIZE(target); j++) {
 			const char *pname = dt_params[i].params[j];
 
-			if (!efi_get_fdt_prop(fdt, node, pname, name[j],
-					      target[j].var, target[j].size))
+			ret = efi_get_fdt_prop(fdt, node, pname, name[j],
+					       target[j].var, target[j].size);
+			if (!ret)
 				continue;
+			if (ret != 1)
+				return 0;       /* reported by efi_get_fdt_prop() */
 			if (!j)
 				goto notfound;
 			pr_err("Can't find property '%s' in DT!\n", pname);
-- 
2.43.0

