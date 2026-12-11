Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984217;
	b=LETEB08cVUAfSBnn9AsL9XRTs3yAipPK2M0o/cdNcClHEz5+LDIzXA3IUxrzfQLNiSL/
	 MV5/+aEF8UPRuHW+JnRjeXAksF9C8DuXgd+HvnhGngXg9qKkCSMZdBE0ZdGuOzIbS3XUq
	 aVlGpgbcd4pbmkgZw1cgLUoUcGu2kbJmbr0nctfUkymA/ojFAgpdAu0lHIZ0KcGD6am11
	 wHkfonxOpp2YynrQbBGZ0KgRbaZqEjFKAdJ41EG2vxkMrzWyOkkaY9Qy0+LO8aQRlYm3n
	 trohD4rS2AEXz1px3ZK2AYzKBDMxHZzDCMI3jsfKsVCQrNhnejbaLNyuzichfPvfEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984217;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KRfTXe6xpsCZDHYafF6pozdkMt7CVo/s2ripdRxgfg4=;
	b=GqSOF5KMuj4F4FjNu2Mh1/EokPpDf19MbPjkzKGrzFqi3PQ6TCw7T8lW3vx+sB4pmSym
	 32nDj+Vxe3AupRcMQ6eqa84jOOW9Zx699OtaFPQ4OLZh5owWXVuLUG1p+NBW4QdLyxkwk
	 tddbNLg7E5jKCbErLg81B9S4JnTQ1Oq9UwySREo8NEXnqEeSSkXfiW1PEf/vI+AVofIYh
	 4++5/URnzHN1QnO+NqP9v/svp9wNfHP7G1j+Y6EsdHRM+vv0eXdGeSA2xAm1om3NGujzT
	 8dYeXHQWd6m1I2ZDhJ/B/9D6go2aI10jwuEWdhgBu9RpvK9rztU8xLQYLYiQ2M9GcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=EJrbIlJO;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D5A606A330;
	Fri, 11 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D5A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=EJrbIlJO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984207; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KRfTXe6xpsCZDHYafF6pozdkMt7CVo/s2ripdRxgfg4=;
	b=EJrbIlJO2KjNFrG4Zs6U7fGQqDmxxTtzDzpfcatUgLQ0VhXer+o8nzOtStQTClEZ4Olse8CgyZNvEpKj6TJRhSZLb3Tn1QgO1x4Lll+CSSEsh3E9Zrd5/fbkaY/qvwEvDVa5+bRXNupWZ2Mp5ff0bdlg17NgJ0iKp8WDnkm+ZHw=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07798014|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00939769-0.00124666-0.989356;FP=2940421912387074508|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLiva5S_1796984206;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLiva5S_1796984206 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:47 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: guozh23@xiaopeng.com,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] efi: fdtparams: reject a DT parameter with an unexpected length
Date: Fri, 11 Dec 2026 18:16:46 +0800
Message-ID: <20261211101646.1859696-1-zhugl3@xiaopeng.com>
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

efi_get_fdt_prop() reads a DT property as a 32 or a 64 bit value:

    prop = fdt_getprop(fdt, node, pname, &len);
    if (!prop)
            return 1;

    val = (len == 4) ? (u64)be32_to_cpup(prop) : get_unaligned_be64(prop);

Only properties of exactly four bytes take the 32 bit path, everything
else is read as eight bytes, so a property that is shorter than that, be
it written by hand in a board file or the result of a truncated blob, is
read past its end.

Refuse a property whose length is neither of the two.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/efi/fdtparams.c | 6 ++++++
 1 file changed, 6 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires firmware-supplied DT parameters; not exercised at runtime.
diff --git a/drivers/firmware/efi/fdtparams.c b/drivers/firmware/efi/fdtparams.c
index b815d2a754ee..007ff57139b3 100644
--- a/drivers/firmware/efi/fdtparams.c
+++ b/drivers/firmware/efi/fdtparams.c
@@ -68,6 +68,12 @@ static int __init efi_get_fdt_prop(const void *fdt, int node, const char *pname,
 	if (!prop)
 		return 1;
 
+	if (len != 4 && len != 8) {
+		pr_err("DT property '%s' has an unexpected length %d\n",
+		       pname, len);
+		return 1;
+	}
+
 	val = (len == 4) ? (u64)be32_to_cpup(prop) : get_unaligned_be64(prop);
 
 	if (size == 8)
-- 
2.50.1

