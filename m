Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530946;
	b=bWVfZB+WcsnhZPKiKd6doYlPLSPIwQkeGQpB0FJgCsZZXnCW9Og4QMoZijBR+UQjRMl4
	 hWxGzwBH0r+TNdqgSkgwo+8jtvj0UAr7xEeUhkoMbzWxrF+i4oWC/7Y5GvwYzchPmCTs2
	 /fAzJrqtDdly/kum05bTt5BlIgiKpjH904+D4GST3+Di2gempwpscuAkN1wxru+LbWb2r
	 S2/IMbsHkhotY9SkvdGEdhnponmM4uvU5U4gWNyi5AWOO1rrocQnzcVBk6UIIxCWR9ynE
	 cdw0qSk1iDfBIwL+1Sc0fC23OsX5+6I5bxdgBhkUT/NTP1JxrYKkvXl4r/2d3k4Jj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530946;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/mR0blHC8ld6ySdkwcx2sKaZ8drEoqLMrMSKhlhAtqg=;
	b=yrz3bbxf67gDLibDNrzVbQrvLsCodAqWEA1y4z2vsww48y1XPnNapRnWRGZ5fcX4wVN7
	 jlRrTOj70cbxvOrpRRGCk4v4TwbouVU7r7uIXlPjD/nvWevETtBLr/5elK4DCxlI7XaU/
	 00akvGc/PU6k3ZYTA7z5iqDd80i0FA5iW0U8ybm8jlSfnRQNmg6QiznRL3ESmrL5bAQ4N
	 gS3nLyihIVSQLol6IE4/NC2EEXXpDDue7OPAQm8cxywbjtr6KN0lG8r6FvDcL3dxwDuJv
	 tEZSRuM9wH4fyFLR2eMgq9FGP5y/K4uKnNFxuBJe7mv197RHO0I7Vzml5PN98zBebbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h78QMlSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C99606A31D;
	Thu, 17 Dec 2026 18:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h78QMlSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFA21F000D9;
	Thu, 17 Dec 2026 18:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530945;
	bh=/mR0blHC8ld6ySdkwcx2sKaZ8drEoqLMrMSKhlhAtqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h78QMlSyH2F8jEiBYMrtxOvtZQdbKfje3mH2L3jiffEGIGLSLYyi9l/8vQpDBEFxT
	 OYtVDhFuhpWplgwZbGZm8XdfdVtpqyCIoBdxAQQd4ZthUgeME01j1uuKMDZ1XmMAzI
	 4klRblXEQ4h+rCdHOvO/oXW6IDP9Lqusf9+IRJfj/p/2NQg0hHv3JhnB5Kzuup0xID
	 jhXHqhdL8oPmDLGqQwYBqJNzSZoX0ZQt10Egyhq5yNdn8tbdaObolmziegO83u1llj
	 1R36yz3WQJoXr7K5LngIIRd2NY8fVqjxWJdi0Z3JAw4PthxN3wjD4Q8r0FRavMjVDI
	 OHNpOFfZe7fDA==
Date: Thu, 17 Dec 2026 19:08:53 +0100
From: Christian Brauner <brauner@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com, 
	jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev, oleg@redhat.com, 
	kees@kernel.org, peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org, 
	tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <20261217-tannenwald-medium-elegant-b8894a080777@brauner>
References: <20261209214808.21440-1-mason@kernel.org>
 <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
 <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
 <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>

> > and if someone is permitted to open that
> > many files then they can blow up 32-bit counters in vfs (dget(),
> > mnt_get()).
> 
> The dentry's are per file and multiple ones can target the same MM. But yeah,
> maybe they need similar care? @Christian?

For dentries we have know about this for a very long time and it was
never as straightforward as just widening the count because the spinlock
and the int share one cmpxchg'd u64 and struct dentry is exactly 192 B.

And you will all notice very very quickly if we just widen that. The
problem is that our unbounded source used to be trivial due to negative
dentries. I have patches from Neil in vfs-7.5.lookup which changes the
rules so the number of children no longer touches the parent's count at
all - something we've done for mounts years ago.

Other sources are references per struct file and references due to mount
copies. Mount copies cost twice as struct file in terms of memory.
Practically it's limited by RLIMIT_NOFILE, file-max, and nr-open. Even
with that completely lifted you'd be looking at 1 TB of files to wrap
it twice that for mounts. So I'm assuming worst case: every unprivileged
user has no limits whatsoever.

TL;DR for dentries it's not a convenient "just widen" it but the problem
is a little less pronounced and we're fixing the one direct source.

Then:

(1) mnt->mnt_count (per-cpu, 32-bit sum)
   Cheapest unprivileged avenue: files open on a mount you own in a
   userns ~1 TiB and only if all limits are completely lifted

(2) pipe->files (unsigned int)
    Cheapest unprivileged way, cost: FIFO opens ~1 TiB and only if all
    limits are completely lifted 

(3) inode->i_count (atomic_t)
    Cheapest unprivileged way, cost: tmpfs hard links in a userns tmpfs
    ~1 TiB the shared anon inode ~2 TiB

(4) sb->s_active
    Cheapest unprivileged way cost: 2–15 TiB

(5) inode->i_readcount
    Cheapest unprivileged way, cost: 2^31+1 read-only opens with similar
    costs as above.

(6) struct file, cred, pid, namespaces, ucounts, fs_struct, files_struct
    unaffected

Easy fixes - even though it's unlikely to be a problem - for the
non-dentry case: s_active, i_count, pipe->files and the mount counts can
just widen without incurring cost (at least on 64-bit).

Now please all go away for Christmas Holidays and leave the LLM
spectacle alone for a couple of weeks.
