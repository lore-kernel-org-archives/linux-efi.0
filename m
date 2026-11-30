Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020064;
	b=T2JqxDMEkVl0A3WLHGy7BJDxJS0MPNW3uAmm/xJY972mN/K1Buf542NwEuawIsFOBgHC
	 jK9h2MYwhoKOXW+uc4FbWFMZjVQYljdIBZQuV6f7NqQiy3wgi5+4ooSq26Bcw1ruOtuOy
	 Ah0QMzYLSLpelo9eqLZS//mbkuylk36owMS3hn4WhJfUEPBSTzy6uB2Vmn3u2KRpz6WQ1
	 dGpS2TtZ4odvby14RV4whTZs62I0omKqHas2/BUmx/6sHH3wYX6IREnhdS1zfXkEnTySU
	 vsQpAqohLlhJsy2hSdmHycIL5zHkUN/j2+KBtM+0C+kLczYNaM+3XLukpzPZTyubf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3CBA+AGn8ocDX7hB5cNCNHusu5lN68JBuG6WAgCCGvo=;
	b=bn4/8Gb+Wh1h+UlpvFl2bxAZMmp8KP5v6US6aSzukkBkB1JZcG6Gz9/IJwIWB8tT7Qpb
	 w1h3dvelO20bKyD9glWSNwIe+opLhWJseA37RNKVKr3KZlQQzGK5IDPOxOKIqs0ua/mvX
	 NJ6PsBN1GkhIOGf+ep24WBZEEgUmB8y5k2z6rBUzbnWY0qFZ6AbrHdcInVZzMd6sOdc+O
	 ng4/1LWz0wFeJpmJYgIfifh0Y6HTYYPzlfxtpTE9DjHbu/iVH4BjRueJ8yyaraAT3v5p6
	 oOvxXuKI1nDxdbMbyUqrojlarQc961W3v4M/hmIvdgoAtZma+67zhMzby+y8HBK2MYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUvNq8YC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CED606A31C;
	Mon, 30 Nov 2026 06:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUvNq8YC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1258F1F00898;
	Mon, 30 Nov 2026 06:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796020063;
	bh=3CBA+AGn8ocDX7hB5cNCNHusu5lN68JBuG6WAgCCGvo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AUvNq8YC5vf51X9qJTVQJ4gGEPMLqRNysoA7fcIXQvDkIjsMH34amJCyDxabGf1rG
	 CG/0tOxvYPyzjz3dPqFlomajIwxsuW8m09ipukflPtaZgGbr1gRLwghQShE3Xz8uKS
	 mwBdp+JmzeMkf/ivS2GQqEOVua5OQLiGEeJE9pcs=
Date: Mon, 30 Nov 2026 07:27:41 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: V SS KARTHIK <vsskartheek@gmail.com>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev, x86@kernel.org,
	linux-efi@vger.kernel.org
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
Message-ID: <2026113026-doctrine-freefall-1d53@gregkh>
References: <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:56:05AM +0530, V SS KARTHIK wrote:
> Hi,
> 
> Upgrading from Linux 7.3.5 (7.3.5-arch1-1) to 7.3.6 (7.3.6-arch1-1)
> introduces a consistent +8.03s stall during early boot before
> start_kernel() initializes printk. Downgrading to 7.3.5 immediately
> resolves the delay.

Can you run 'git bisect' to find the offending commit?

thanks,

greg k-h
