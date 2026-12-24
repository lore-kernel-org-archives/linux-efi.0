Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115122;
	b=MqMrdyL/p9uRFn7KHwcWabXrdeLHheFD7y+PMyIDB7gFrcRoOqELcWwI6bhoONgAcNXd
	 cX5DBd5Odr15/J8dXCZSlPcsRDY1nhFYkFRx/HpvWqwnSmQhYEhuRQUKcCPh4p/r7v1sy
	 HWSHfGBmGCb4F+5AgIatK/6ta0xIO77ZDcWHzQgynAb1g5dWwXAipgVe3wYiDIcuQ6ETm
	 Qtp4IWifbNA6f6VvwxDWvqJZnsWvTNvsIePKH3KxGxUTbz0CrBA+G1ysVc3JFamaBHloR
	 Fz1yP/CDFxEzJsV1uyjzof435XH19nMuP15/vOFBmuctMWYMIZq9b1yQAcMIRM3XUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i2nkaa/ndNnzcb/KSSyK83qlEHaGwqqgMTAKTVGcY1E=;
	b=kIVaDaaS7PPe9PH/5fhn5sqmRD1P6ngtWCfWzQlxXtO6VgkNXhBQcZolgQpNnXhhAVkV
	 Wk4yTouCKrK9TxLIKN8DQAz60RG+WRCTJBjccA7ZWukQuRhIzhkZhLhi0wnXtyBbzvzsW
	 dnAAbWvThWvNc2o2Ut2QARtF04U3mBAvdX4PC30ubAYrHPTGJ2ZaLNHgI5r/eybFMYTpi
	 XMp0epAkG3BA4tzYFlLwtOsEDh9N0HjQL5rLpkIhp1QKAUbNTXUHymul7UTRsz6hpO8jZ
	 o5P58BVULnw0if3CheIJrSOwEYhiyJREP11WjhcV8I+8OVpVaVS2mOlopPRUBTI9y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gp4APv5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 46ACC606A68E;
	Thu, 24 Dec 2026 12:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gp4APv5S
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4DB761F00AC4;
	Thu, 24 Dec 2026 12:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115121;
	bh=i2nkaa/ndNnzcb/KSSyK83qlEHaGwqqgMTAKTVGcY1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gp4APv5SsdUYZjzUxuWye6nO1IqCdC/O9yfWXI7Dv++KpOQ85EIFbdaJVIdYbd0bB
	 UV1lONan9fZnp/3bVltXPYWfdYoSCyokU0G13QrR2PRfsc12monOkaWezvbs09fzrq
	 9T7lSsN7oFz00mkyCoEoBuWAq7m6yC95NI4R8Kl+fRVPeSCTwoFHLLa7jNMAVlRuxU
	 q7RcTN1v4u0RRql+ns0ojkOV9fXSEYBBpbVNPAbL/B1Obpi+QsVIYxS18xoVuRJgNa
	 H5LPDeJH+qu/RubTNHGw1EWsU22e9XCZrd4oHV9JZUhDW2YvrwczWWT8Q/F5FOvkpN
	 +0Vb3+IHhY2Qw==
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
Subject: [PATCH v4 04/10] tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
Date: Thu, 24 Dec 2026 14:24:54 +0200
Message-ID: <20261224122500.2024904-5-jarkko@kernel.org>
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

vtpm_proxy_fops_poll() always reports EPOLLOUT, even when the next
write() cannot succeed:

1. Before read() consumes a request, vtpm_proxy_fops_write() returns
   -EIO because STATE_WAIT_RESPONSE_FLAG is clear.
2. After vtpm_proxy_fops_undo_open() clears STATE_OPENED_FLAG,
   vtpm_proxy_fops_write() returns -EPIPE.

Fix:

1. Report EPOLLOUT | EPOLLWRNORM only while STATE_WAIT_RESPONSE_FLAG
   is set. Wake pollers with both bits when vtpm_proxy_fops_read()
   sets the flag so that callers waiting only for POLLWRNORM wake up.
2. Return EPOLLHUP | EPOLLERR when STATE_OPENED_FLAG is clear.
   select() checks EPOLLERR but not EPOLLHUP for writefds. Without
   EPOLLERR, a caller waiting only for write access can sleep forever
   if tpm_chip_register() fails.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b67386cdd696..98072f1e38a4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -120,6 +120,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
+	wake_up_interruptible_poll(&proxy_dev->wq, EPOLLOUT | EPOLLWRNORM);
 
 	return len;
 }
@@ -185,23 +186,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
-	__poll_t ret;
 
 	poll_wait(filp, &proxy_dev->wq, wait);
 
-	ret = EPOLLOUT;
-
-	mutex_lock(&proxy_dev->buf_lock);
-
-	if (proxy_dev->req_len)
-		ret |= EPOLLIN | EPOLLRDNORM;
-
+	guard(mutex)(&proxy_dev->buf_lock);
 	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
-		ret |= EPOLLHUP;
-
-	mutex_unlock(&proxy_dev->buf_lock);
+		return EPOLLHUP | EPOLLERR;
+	if (proxy_dev->req_len)
+		return EPOLLIN | EPOLLRDNORM;
+	if (test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state))
+		return EPOLLOUT | EPOLLWRNORM;
 
-	return ret;
+	return 0;
 }
 
 /*
-- 
2.47.3

