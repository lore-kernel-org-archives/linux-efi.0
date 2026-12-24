Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115118;
	b=Ge6N/iD78oC50shCIyAueAM3xXse2Y557nZJ1O7VdvijVX8FURnGw/AnswBajgJblSt+
	 Q9Dkm5JnY2nAePUDNMyZls70zgeikzwN7Y0ELTzLNdR+MC6Vp/lrI3ldBgaTF3aq7tQp7
	 z2NvdzQwvsRtQaOglcAw6pUy4EMUzc8Zv3w0jX6Pd6zhYUz7jDDerlFpil3ZfWHc9/mBk
	 gTT7Rg55fhv2oYWtOfx9ZWsyjIFP952azvaIX+BMXurVyZxEXij/qRODKYy92oqj2b/eW
	 JblqGPzO1JBSF+wE5jKg6k8DKkHvRoUpEc6wC4Ldx1lkBOqP/PaseAr0CgF4Wtexaiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eWdnWcNQTdUSJNZ22Dyp9cfa3X4IYJ99o1kd2odQTvI=;
	b=eDXKwiy2tpWH+TPE7Id/polEvM0SDP2DJA48oMAxI+4qsLoPp6I9ALAX6N4aH3/nYWEX
	 ECayhF6+Auh3R5TG6NulM+sxDiiCcr/45erqsWz4Uac8R/ltbZw2z7McRwhwqpmduWKtI
	 3nFwIKizsn0e7Sv5xEIGgaIcdaNLzjNxvcnAewI7LHAUFAHijNbsbZeRR4GZ0c1rUOzrZ
	 djKZlFSl7KLikapSPQksA3tzCXyYXdZEgwSSpF8lAaBVEGLOvpB8ju0llwziJRoP+zE/T
	 CEhw26Hp3Tlj0eTgv2ObjYjtHwLemQEQUF2RsnCCgqnZUstTEK7Ol51VGpQ+ausrZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcXoyaLP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 216A4606A321;
	Thu, 24 Dec 2026 12:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcXoyaLP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E0B11F000DD;
	Thu, 24 Dec 2026 12:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115118;
	bh=eWdnWcNQTdUSJNZ22Dyp9cfa3X4IYJ99o1kd2odQTvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XcXoyaLPm+J19Dpj2S++Su+r3Rtmm8bcGSE7Jjfv/PcreJ5o5FPm5WFg2Uk3T4/I/
	 cIurZ4ZVIQdkk1GFJsyv9s9SZqO0gdlsby0wR2UqNjpc+GmrX6GngvC7/rkEdYWdXl
	 RBmjsWqiG9VKeclwZS7+a55iYAtRPjuHsh9siw7A4T9A0/WTIj9UmkHIIeY60meYmz
	 XEggHON+D9A95oH+yxecKZ/V4/+woaiMDQUkNzyex4bGiBMqLXl7jvgKDcsd3cEyz4
	 052nrrR7pSvnYhJhfmXE8DO0hqSL08SVykqrsYZZCkqxF0UsrO6XbaHojbOlRiwx2E
	 LxD3sxJ8kGJ9g==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH v4 03/10] tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
Date: Thu, 24 Dec 2026 14:24:53 +0200
Message-ID: <20261224122500.2024904-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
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

vtpm_proxy_fops_read() waits for proxy_dev->req_len to become nonzero
before taking proxy_dev->buf_lock. This causes two problems:

1. With O_NONBLOCK set, read() sleeps instead of returning -EAGAIN.
2. If two readers wake up for the same request, the first reader
   clears proxy_dev->req_len. The second reader returns zero as if
   it had reached EOF.

Fix:

1. Check proxy_dev->req_len under proxy_dev->buf_lock and return
   -EAGAIN if no request is queued and O_NONBLOCK is set.
2. For a blocking read, drop the lock before waiting and recheck
   proxy_dev->req_len under the lock after each wakeup.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 66fd723ea529..b67386cdd696 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -80,21 +80,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	size_t len;
 	int sig;
 
-	sig = wait_event_interruptible(proxy_dev->wq,
-		proxy_dev->req_len != 0 ||
-		!test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
-	if (sig)
-		return -EINTR;
+	for (;;) {
+		mutex_lock(&proxy_dev->buf_lock);
 
-	mutex_lock(&proxy_dev->buf_lock);
+		if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
+			mutex_unlock(&proxy_dev->buf_lock);
+			return -EPIPE;
+		}
+
+		len = proxy_dev->req_len;
+		if (len)
+			break;
 
-	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		if (filp->f_flags & O_NONBLOCK)
+			return -EAGAIN;
+
+		sig = wait_event_interruptible(proxy_dev->wq,
+					       READ_ONCE(proxy_dev->req_len) != 0 ||
+					       !test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
@@ -108,7 +116,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	}
 
 	memset(proxy_dev->buffer, 0, len);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -156,7 +164,7 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 	}
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-	proxy_dev->req_len = 0;
+	WRITE_ONCE(proxy_dev->req_len, 0);
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -358,8 +366,8 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 
 	proxy_dev->resp_len = 0;
 
-	proxy_dev->req_len = count;
 	memcpy(proxy_dev->buffer, buf, count);
+	WRITE_ONCE(proxy_dev->req_len, count);
 
 	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
-- 
2.47.3

