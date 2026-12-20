Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772541;
	b=hlcnSLjb8DEK93llEatwz+k7UY+WDw4LTs7hMWQJo0p8LI4EzvX6NJr7cuPaikZ8r5Xr
	 6zYG7BnblW6+wogiR7+QdtyAGorxGDwSDy5qocMxHw2rMEJkQfIeF4s49UgMd3lxsjNO4
	 PBYWDsJ+KOJzyvmbWXYs40yNgU1oJB3hOrbQmv/Ysr+pk9DKQB7vbPthi3i7eNqh0EAVa
	 J7jMttW+TjKD4Ipj+qHQzhVjy0mw6r4FoQP7hyIanhVSkFsTt0h3I//HXs8BvuUlnP9Jo
	 PUYJ8tNuC/bSugtHvoKiHcAB7c54XEdyrYlXz/atVsaZrvbKuLJ/0z0PWue1q8l8mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772541;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yRHuUAbJNcGvpl53iFzgzcIhZxGEuSnCBjMyrki7vyY=;
	b=4UjN0UAG86IlYAHP9iukM6Ha0lUOt3bu7wuENGM215oseNGEn1SI5OjnAspcMOIwpzMS
	 PyobZ7wjGt7xOW3G5iTXLFf3bsMyByWiYZBIzk4x+3LSada/njEiqWpJCzVBZaMiOFmjB
	 fh5BoMyNnTQrk0VVwHehcP90n5moymWmPpCSYepd6rka6Vzq1pnglA6MBjPFfPSKsFmr8
	 4aE8UU18epRRINcVt1gM2DV7lGnT1rVHdX2AGIJr2olfJkeXRqTyyyw+wQPocGKUIyFuE
	 8Pbj2qLZnprpM1tV6UzGSRqYLxVz15sAnygb1CAdaaJW/wSJ6dOkMJC+7Mb+lUU/fSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACnYJtMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8EC606A31A
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 13:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACnYJtMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F751F000DC;
	Sun, 20 Dec 2026 13:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772541;
	bh=yRHuUAbJNcGvpl53iFzgzcIhZxGEuSnCBjMyrki7vyY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ACnYJtMSWDuwu80yha/DQI+gYWLGBo4c8P7BfUMQaBTfi1O+XRgolwtwb8ULABInE
	 ZVO8T+Az2qBBH0nh3MJZQf2KL5JI2zaJdgkM1CcdAjspL2EppBy4/6vRZpfEUoR/S8
	 XkaoGLW+JaxhRGsFaYQDZ+c9EQ869R4ORdSkcWOIhz5HrK1i41rsosNxEcT66s8Z0+
	 B3yiweYwJhQEHIb6EQRiJWKIJssGhf+mRHu16tToEejsAenHSWFNdbIoxEk9o/81iX
	 IJXhf0Aqr4/HrAx9mDVvLUSR2wKDebT/HcEeoH/jFaw2zV/RIxcGpVHG/h+Etd0lMx
	 89pbeg44VDO+g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0B307198003A;
	Sun, 20 Dec 2026 08:15:39 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 08:15:39 -0500
X-ME-Sender: <xms:-dQna5ZzhVCyZIWbwxnHs1Y7xMIYjZlZJFF5ZG2DNTJ6tdocYGrE1A>
    <xme:-dQna7POgawy150flukdZOVQcmFa_Zt0mB7wJmBOEjHJA2MSsNKC4I-dRF5oN2gIK
    9Hk4ly0_9qRmFxFbyhFeHim0C3hdmXJyHOkC_xLuBivWOcynP1kcGwm>
X-ME-Proxy-Cause: dmFkZTG3z8awCrPEcCYFLLsXBrbU1HXtYFt0FNSisSDzYi9z9XdFt3qyGmjugJZnMzYPbW
    1o2agiUIKKzoTFLTZfJ8mTMUPYFY3/PNYdwWH9qxWxv1WRGMUUdwPKjOqOZj/Vy8DR6WFb
    koHoDUSq2XxahsDBopvZmhoY7POuX68OCGpuAFWyK1Jer+GtACEcj9PjJ3slcYyRGk1qdM
    LybBkKVGMGmJ4iv869v3TBMjtvQ4cwc2nduFHEqRzCaY8ae3zXBHdOC1XW1cu3nQWlnYNz
    9ST4ak2kFYVjh9kr0jPwCJDEVC+H1VjsojSUL6nROPpFy9HFYieN/356vktvgwdW1r+RA8
    wa20eToVETdOEUwHaUPMrj7AxZN2sWTbFlXohTci+CnHpfjSQRDN+GOMjGJlzyUbu6KO5K
    jwwC26k8J2yeG0yzWGSeyfm/wZ0JmBHPQshkJa/9o+tcs/RrvE8Vx0I3M6fg4Jn77DMkWM
    /I5G3psXDkAbIJ1yDyEtv85XB2rDs7W7Y+cANo30xLolC3qvesMvzUWIz4TqhXEaAXINZj
    yUmlIAwFLqdVhhBHbFzZKlxkaZikuXqwMoD7ODju1/5a8U7T6AjqnGTVDJ6S6abdHA+jNN
    yJmTlGPpRkdtvvZ9NmqoCokLF+DXf3AKxpa0HYlcjxxcLnBwOH9C7AxwDF8w
X-ME-Proxy: <xmx:-tQna5tl0H21LIFwj-3jUVc4_2ogPxPWwNdBI_TEuQsPV19BDdrvTQ>
    <xmx:-9Qna8ei0VaJIr0Q9wUwio-weRYyUeBUi2vt9S9mAYoGQfTNuM4-pA>
    <xmx:-9QnazanMxmtKZgOnTnDfRm_C1rVlbX-s5xZbq5mX6htPsTDs5erOA>
    <xmx:-9Qna-azuP0ELaIu56NoIkKUUUUtI_kwJNz3nngZBsztaGw20cdGuQ>
    <xmx:-9Qna4KNEMjYCYNTlS2evhbZkFqMJzgPXMYNf1_b04wrDZuC4a3Jgi_4>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 108EBF80093; Sun, 20 Dec 2026 08:15:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AgxdPHbFVOl3
Date: Sun, 20 Dec 2026 14:15:15 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Li Zao" <l1za0.sec@gmail.com>, "Jeremy Kerr" <jk@ozlabs.org>
Cc: "Anisse Astier" <anisse@astier.eu>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Yihe Zhang" <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Message-Id: <9371a63a-4ef4-42b1-9b36-1fb7baa88c2c@app.fastmail.com>
In-Reply-To: <20261220111325.959067-1-l1za0.sec@gmail.com>
References: <20261220111325.959067-1-l1za0.sec@gmail.com>
Subject: Re: [PATCH v2] efivarfs: initialize statfs ratelimit flags once
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sun, 20 Dec 2026, at 12:13, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> Setting ratelimit flags after every rejected request clears the internal
> initialization flag and replenishes the budget on the next call. Set the
> message flag in the initializer to preserve the active rate window.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> v2:
> - No code changes from v1. Add the runtime validation summary and complete
>   reproducer below.
>

Thanks for taking the time. I will keep the v1, given that the code changes
are the same.


> Testing:
> Validated on Linux 7.4.0-rc7 at commit
> 9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU x86_64 guest booted with
> OVMF EFI firmware and CONFIG_EFIVAR_FS=y. The guest mounted efivarfs, checked
> that the firmware's QueryVariableInfo() was available, and created a new
> 512-byte nonvolatile variable before each of 12 statfs() calls. The returned
> f_bfree drops when statfs() obtains fresh data from firmware and stays at the
> previous value when the rate limiter returns the cached value.
>
> In five fresh boots before the patch, f_bfree refreshed in 10 of the 12
> variable-creation samples, including six refreshes after the initial burst
> of five quota units had been consumed. All samples completed in under one
> second. With this patch applied, all ten fresh boots refreshed only the first
> four samples and returned the cached value for the remaining eight; there
> were no refreshes after the burst was consumed, and each run again completed
> in under one second. The reproducer below is self-contained and is not part
> of the commit.
>
>  fs/efivarfs/super.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> --- a/fs/efivarfs/super.c
> +++ b/fs/efivarfs/super.c
> @@ -96,12 +96,13 @@
>  	storage_space = remaining_space = 0;
>  	if (!sfi->mount_opts.nostatfs &&
>  	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
> -		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> +		static struct ratelimit_state _rs =
> +			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> +						   RATELIMIT_MSG_ON_RELEASE);
>  		static u64 storage, remaining;
>  		static DEFINE_SPINLOCK(lock);
> 
>  		if (!__ratelimit(&_rs)) {
> -			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
> 
>  			spin_lock(&lock);
>  			storage_space = storage;
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> -- 
> 2.51.0
>
> Reproducer (poc.c, complete and not part of the commit):
>
> /*
>  * efivarfs statfs() rate-limit reproducer.
>  *
>  * Runs as the static init process of a disposable EFI-booted guest.  A new
>  * non-volatile EFI variable is written before each statfs() call.  A fresh
>  * firmware query therefore returns a lower free-space value, while a denied
>  * statfs() call returns only the previously cached value.
>  */
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <inttypes.h>
> #include <stdarg.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <string.h>
> #include <sys/mount.h>
> #include <sys/reboot.h>
> #include <sys/stat.h>
> #include <sys/vfs.h>
> #include <time.h>
> #include <unistd.h>
>
> #define EFIVARS "/efivars"
> #define VARIABLE_GUID "12345678-1234-5678-9abc-def012345678"
> #define VARIABLE_DATA_SIZE 512
> #define VARIABLE_SAMPLES 12
>
> static void say(const char *format, ...)
> {
> 	char buffer[1024];
> 	va_list args;
> 	int length;
>
> 	va_start(args, format);
> 	length = vsnprintf(buffer, sizeof(buffer), format, args);
> 	va_end(args);
> 	if (length < 0)
> 		return;
> 	if ((size_t)length >= sizeof(buffer))
> 		length = sizeof(buffer) - 1;
> 	(void)write(STDOUT_FILENO, buffer, (size_t)length);
> }
>
> static void mount_filesystem(const char *source, const char *target,
> 			     const char *type)
> {
> 	int result;
>
> 	(void)mkdir(target, 0755);
> 	errno = 0;
> 	result = mount(source, target, type, 0, NULL);
> 	say("POC_MOUNT type=%s rc=%d errno=%d\n",
> 	    type, result, result < 0 ? errno : 0);
> }
>
> static int64_t elapsed_ms(const struct timespec *start)
> {
> 	struct timespec now;
> 	int64_t seconds, nanoseconds;
>
> 	(void)clock_gettime(CLOCK_MONOTONIC, &now);
> 	seconds = (int64_t)now.tv_sec - start->tv_sec;
> 	nanoseconds = (int64_t)now.tv_nsec - start->tv_nsec;
> 	return (seconds * 1000000000LL + nanoseconds) / 1000000LL;
> }
>
> static int create_variable(unsigned int index)
> {
> 	char path[512];
> 	unsigned char value[4 + VARIABLE_DATA_SIZE];
> 	uint32_t attributes = 0x7; /* NV | BS | RT */
> 	int fd;
> 	size_t done = 0;
> 	size_t total = sizeof(value);
>
> 	snprintf(path, sizeof(path), EFIVARS "/StatfsProbe_%02u-" VARIABLE_GUID,
> 		 index);
> 	memcpy(value, &attributes, sizeof(attributes));
> 	memset(value + sizeof(attributes), 'A' + index, VARIABLE_DATA_SIZE);
> 	fd = open(path, O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
> 	if (fd < 0)
> 		return -errno;
> 	while (done < total) {
> 		ssize_t result = write(fd, value + done, total - done);
>
> 		if (result < 0) {
> 			int saved = errno;
>
> 			if (saved == EINTR)
> 				continue;
> 			close(fd);
> 			return -saved;
> 		}
> 		if (result == 0) {
> 			close(fd);
> 			return -EIO;
> 		}
> 		done += (size_t)result;
> 	}
> 	if (close(fd) < 0)
> 		return -errno;
> 	return 0;
> }
>
> static void power_off(void)
> {
> 	sync();
> 	(void)reboot(RB_POWER_OFF);
> 	for (;;)
> 		pause();
> }
>
> int main(void)
> {
> 	struct timespec start;
> 	struct statfs st;
> 	uint64_t previous_free = 0;
> 	unsigned int refreshed = 0, cached = 0, invalid = 0;
> 	unsigned int post_burst = 0;
> 	int64_t sample_ms;
> 	int result;
> 	unsigned int index;
>
> 	setvbuf(stdout, NULL, _IONBF, 0);
> 	say("POC_BEGIN reproducer=efivarfs-statfs\n");
> 	mount_filesystem("proc", "/proc", "proc");
> 	mount_filesystem("sysfs", "/sys", "sysfs");
> 	mount_filesystem("efivarfs", EFIVARS, "efivarfs");
> 	(void)clock_gettime(CLOCK_MONOTONIC, &start);
>
> 	errno = 0;
> 	result = statfs(EFIVARS, &st);
> 	sample_ms = elapsed_ms(&start);
> 	say("POC_SAMPLE index=00 ms=%" PRId64 " rc=%d errno=%d blocks=%" PRIu64
> 	    " free=%" PRIu64 "\n",
> 	    sample_ms, result, result < 0 ? errno : 0,
> 	    result == 0 ? (uint64_t)st.f_blocks : 0,
> 	    result == 0 ? (uint64_t)st.f_bfree : 0);
> 	if (result < 0)
> 		goto out;
> 	previous_free = (uint64_t)st.f_bfree;
>
> 	for (index = 1; index <= VARIABLE_SAMPLES; index++) {
> 		int create_result = create_variable(index);
>
> 		errno = 0;
> 		result = statfs(EFIVARS, &st);
> 		sample_ms = elapsed_ms(&start);
> 		if (create_result == 0 && result == 0) {
> 			if ((uint64_t)st.f_bfree < previous_free) {
> 				refreshed++;
> 				if (index >= 6)
> 					post_burst++;
> 				previous_free = (uint64_t)st.f_bfree;
> 			} else if ((uint64_t)st.f_bfree == previous_free) {
> 				cached++;
> 			} else {
> 				invalid++;
> 			}
> 		} else {
> 			invalid++;
> 		}
> 		say("POC_SAMPLE index=%02u ms=%" PRId64 " create=%d rc=%d errno=%d "
> 		    "blocks=%" PRIu64 " free=%" PRIu64 "\n",
> 		    index, sample_ms, create_result, result,
> 		    result < 0 ? errno : 0,
> 		    result == 0 ? (uint64_t)st.f_blocks : 0,
> 		    result == 0 ? (uint64_t)st.f_bfree : 0);
> 		if (result < 0)
> 			goto out;
> 	}
> 	sample_ms = elapsed_ms(&start);
> 	say("POC_SUMMARY samples=%u refreshed=%u cached=%u invalid=%u "
> 	    "post_burst_refreshed=%u elapsed_ms=%" PRId64 " within_window=%d\n",
> 	    VARIABLE_SAMPLES, refreshed, cached, invalid, post_burst, sample_ms,
> 	    sample_ms >= 0 && sample_ms < 2000);
> 	if (invalid || sample_ms < 0 || sample_ms >= 2000)
> 		say("POC_RESULT=INCONCLUSIVE\n");
> 	else if (post_burst)
> 		say("POC_RESULT=RATE_LIMIT_BYPASS_OBSERVED "
> 		    "refreshed=%u post_burst=%u\n", refreshed, post_burst);
> 	else if (refreshed == 4 && cached == 8)
> 		say("POC_RESULT=RATE_LIMITED refreshed=%u cached=%u\n",
> 		    refreshed, cached);
> 	else
> 		say("POC_RESULT=INCONCLUSIVE\n");
>
> out:
> 	say("POC_END\n");
> 	power_off();
> 	return 0;
> }
