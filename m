Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115126;
	b=MWAKgwpgozJEz7TxpZZiHFLazld/emBFyoZEe1tRAbt16gX3DuJVCwi6rCufCgNx1GLu
	 JhoAp21hvnIshPzqdfiFEpSY9TqdACGeiVixogRKVYB0v52S1hx0nIN6Mu8dIJV6JHldX
	 1/M0f1tlp+hDklh59nbnlQHyJFa5lzri2XKgIMiLJOmR//SKDT1ge02ldXNGT2+tIDERm
	 X+NRH9729CctBpd5c72QNk88G4g0Y6p6IKvUun/s7oXLzHnOQjKjnfXRenx3Qfl9iOsiM
	 Q6UJt/7NbbywY0LTt+eukTK46XENAXkFue8ad0+jKESS5XHao0L8xPqcw+HuGVrxsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	b=a4WMVsNzHx1hW4aetU7U15LUMPHP6Wkr7mB1oyUDwwCyN3IjMFr5ee4EH6yGOvfetN4J
	 /EmK9KRdZkbzuHYVnGSwn/VUUG51UDUXN+SFRqiRNxT50Jrtez6hUWy1lbqc3w5IYXMCC
	 3+aKJHL7zaSpcfzCggkJIJNflWjxM57Axy6gqkg4AKGEayc8H7feiYDbtQJAaoYGGG4cu
	 /0Ddh06IsC4zyOriFC1PkM3r5Nru0puRioA33c5e4mznON0BuGmUDvmJyfCW6lcAGRygT
	 gwUPhMf9iSCjimOUjLwrb4NRnLWzNIev8zj7hbaDi/q/9pPKj7RdC7OFXiZGBsbbRHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4F1IOCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C2CD606A31A;
	Thu, 24 Dec 2026 12:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4F1IOCA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 23B9E1F000D9;
	Thu, 24 Dec 2026 12:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115125;
	bh=EfhkLl830tgHhab5IkjJGCw6Ky8RXvV4XC9peAjk3ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y4F1IOCA+z0VptV8javuA/Cld52wIBM/7Clm7j6OfJTc5Zb7uLbtsYFiRcW65Qvy4
	 ctAksgjOs4oV2vZc4P6cCcwLXHwHxeKI5UZwEozDdYQ8fb0cyTPCqqCP80/JFzvTpu
	 9akw7QQk2t9Ob3BK6FOV2glYcnkIxX+Y+JzQ8Kak+YPbUp/iCkWMN8jwe48BwG8NbI
	 FiGbTKwx0g8lznS5HvB7xb4ujCIVZAzw+dsFNekWJ/wgf2JXlTgeBzx5YTB4KKOgQz
	 pjf4FX6l8KBJ9O8JSFqVpMqQucvQjvH+1s8i2rOEh1zdBNYQmL31kEpd6bhcEp2EcP
	 6NDmmnfbOY7ZQ==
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
Subject: [PATCH v4 05/10] tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
Date: Thu, 24 Dec 2026 14:24:55 +0200
Message-ID: <20261224122500.2024904-6-jarkko@kernel.org>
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

Closing the file descriptor returned by VTPM_PROXY_IOC_NEW_DEV can call
vtpm_proxy_fops_release() before vtpm_proxy_work() finishes:

1. If proxy_dev->work is pending, flush_work() forces it to run.
   tpm_chip_register() then issues commands that no one can read.
2. If vtpm_proxy_work() is running, tpm_chip_register() can be waiting
   for a response in tpm_try_transmit().

In vtpm_proxy_delete_device(), do this:

1. Call vtpm_proxy_fops_undo_open() once to clear STATE_OPENED_FLAG
   so that vtpm_proxy_tpm_req_canceled() reports cancellation.
2. Call cancel_work_sync() to cancel pending work or wait for
   vtpm_proxy_work() to finish before testing STATE_REGISTERED_FLAG.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 98072f1e38a4..f024eb3fd1c4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -468,18 +468,6 @@ static void vtpm_proxy_work(struct work_struct *work)
 		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
-/*
- * vtpm_proxy_work_stop: make sure the work has finished
- *
- * This function is useful when user space closed the fd
- * while the driver still determines timeouts.
- */
-static void vtpm_proxy_work_stop(struct proxy_dev *proxy_dev)
-{
-	vtpm_proxy_fops_undo_open(proxy_dev);
-	flush_work(&proxy_dev->work);
-}
-
 /*
  * vtpm_proxy_work_start: Schedule the work for TPM 1.2 & 2 initialization
  */
@@ -597,14 +585,13 @@ static struct file *vtpm_proxy_create_device(
  */
 static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 {
-	vtpm_proxy_work_stop(proxy_dev);
-
 	/*
-	 * A client may hold the 'ops' lock, so let it know that the server
-	 * side shuts down before we try to grab the 'ops' lock when
-	 * unregistering the chip.
+	 * Wake up anyone waiting for a response before waiting for
+	 * tpm_chip_register() to finish or taking chip->ops_sem for write
+	 * in tpm_chip_unregister().
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
+	cancel_work_sync(&proxy_dev->work);
 
 	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
-- 
2.47.3

