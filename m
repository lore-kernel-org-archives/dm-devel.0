Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267992;
	b=v9p5PJYPeiLOGGWtFkokweRyVqby996RdVfP50QZxWLw6Whi3zVqiRxjieirwRWGRmH0
	 ydMlydMoz0A8pNN5QFd+5p462Z+kwJHHpCr1F9X50l0k8YYkXrn94Xq+8/eawUfHf8Soj
	 7VvisyT53ZbDvRxjpqTyu0MpSv/nrizMhkGBFkKl4hRc0A5HiAPAIbR89dGgsPhTvcCrY
	 JAz25bSy+fbifTGpQVFFIS+PWPVfyuHLCBJbC3qCKLXREb0vlYrDS8+QgXT86BI617yWx
	 k+vlHpLPHmAmABzucyhwSEgI299Tf5dd4z8HhvVYtIKho3xWyTaGTw4CylqlChApVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=eKIgGCWdbqAyFCXBrsvc+WdDLEh2ovIZoNtP9Zd2IMA=;
	b=VDuN3iESo+WdgErLugLi6gEGV5rTWO7YHliRMkJcL4Rjao/xKeUdFnsXHICgHF+wXo8X
	 66Onc5GBFOw9GbXPsTaMcABFx8nFhtfnYeSDtsLEhPh79gjQ0PTwFtkuVD9Tu7losNeI8
	 7I5zMb0WW6jng1AfCpfh1Vr+xfILpfVFqmZxOkM+u+5avchflPUnm7DKlgt3Uv0vk/h50
	 hub7S91zmahQDCi1y/i8ukx3xxJ8MSKMPGA9/IsRnLVIlIWoseIjEQHni7XPA1CRJbgDK
	 M2A8cGHg450LXy7/WPeuLD4wwa8xhYiIt+UTAYn6JN7BHscRj/rjftSoC1OXczerA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LUaB7aqb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3520C606A33A
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3520C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LUaB7aqb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797267991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eKIgGCWdbqAyFCXBrsvc+WdDLEh2ovIZoNtP9Zd2IMA=;
	b=LUaB7aqb67WgPxBeIrGiHw2khUYtyM0tSgdYyz9rdB0azCLkttTx0JLvFX2Rj56KITXoS0
	Fi5ialmGdQHgUjQXt4oVo8qM9psl7B2sL5JvTotrKkoT9AJy6LbwOqQFSVLRj12T14vmm7
	HuOkadGZv4BD31nm1+SCTFbB9XzsEZ0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-AY4SMD6oOgam7VF_D3cKMw-1; Mon,
 14 Dec 2026 17:06:24 +0000
X-MC-Unique: AY4SMD6oOgam7VF_D3cKMw-1
X-Mimecast-MFC-AGG-ID: AY4SMD6oOgam7VF_D3cKMw_1797267983
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2580119560AA;
	Mon, 14 Dec 2026 17:06:23 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C2D5C30002E2;
	Mon, 14 Dec 2026 17:06:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BEH6Lgc2324414
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 12:06:21 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BEH6Loo2324413;
	Mon, 14 Dec 2026 12:06:21 -0500
Date: Mon, 14 Dec 2026 12:06:21 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle
 repeatedly
Message-ID: <ayAiDQT4LT-vn2KM@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-6-mwilck@suse.com>
 <axzT4way8-o3h9Dz@redhat.com>
 <936e688a8608b25af159771617382855629c9748.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <936e688a8608b25af159771617382855629c9748.camel@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OkJxVElDnqkHZtgQ7x90XsZ6QZj3A6-GW3p6Em2zY3M_1797267983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 09:43:47AM +0100, Martin Wilck wrote:
> On Fri, 2026-12-11 at 23:56 -0500, Benjamin Marzinski wrote:
> > On Thu, Dec 10, 2026 at 11:54:55PM +0100, Martin Wilck wrote:

[...]

> > >  size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char
> > > *wwid)
> > >  {
> > >  	char buf[WWID_SIZE], *dst;
> > > @@ -153,6 +177,20 @@ repeat:
> > >  	}
> > >  
> > >  	*dst = '\0';
> > > +
> > > +	/*
> > > +	 * The WWID may have been mangled more than once, e.g. if
> > > the device's
> > > +	 * WWID contained a \xHH sequence, which sg_inq mangles to
> > > \x5cxHH.
> > > +	 * Such sequences must be strictly avoided in WWIDs used
> > > by multipathd,
> > > +	 * because libdm mangling/unmangling will modify them, and
> > > because
> > > +	 * libdm rejects "\x5cx" right away. Therefore unmangle
> > > until no \xHH
> > > +	 * sequences are left. This terminates, because every pass
> > > shortens
> > > +	 * the string by at least 3 characters.
> > > +	 */
> > > +	if (!bad && !invalid && mangled)
> > > +		while (unmangle_in_place(buf) > 0)
> > > +			;
> > > +
> > 
> > If we do this, do we need to worry about this check above this, where
> > we
> > retry to deal with a wwid with invalid and mangled characters? Won't
> > all the
> > mangled characters be taken care of?
> 
> After running through the first loop with !keep_invalid, there should
> be no invalid characters left in the WWID string itself. But they can
> be "recreated" from '\xHH' sequences by the libdm "round-trip" when we
> create maps.
> 
> The unmangle_in_place loop is for the case where we still have '\xHH'
> sequences in the string. It can happen if the '\' itself was mangled.
> The test cases in wwid-mangle.c that are fixed by patch 5/5 are
> examples of such arguably weird "WWIDs".

My oversight was that if we don't set invalid to false when mangled is
true, we always pick the unmodified wwid, which then would have both
invalid and mangled characters. 

Also should the unmangling code (both in mangle_in_place() and in
maybe_unmangle_wwid() itself) check _is_whitelisted_char() and set the
character to '_' if it's not whitelisted, instead of just checking that
it's printable with unmangled_char().

We could be really pendantic and handle non-printing multi-byte utf-8
characters also, but I'm not sure that's necessary. If we did that, it
would probably be easier to do the recursive unmangling first, and then
do a second pass were we checked for whitelisted characters, excluding
non-printing multi-btye characters.

-Ben

> Martin
> 
> > 
> > -Ben
> > 
> > >  	/*
> > >  	 * 1. If we found an invalid character, it can't be
> > > mangled by udev,
> > >  	 *    use original WWID.
> > > diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
> > > index da4b4c9..1ba3fd5 100644
> > > --- a/tests/wwid-unmangle.c
> > > +++ b/tests/wwid-unmangle.c
> > > @@ -255,8 +255,6 @@ static void test_wwid_unmangle_05(void **state)
> > >  	const char *const expected = "wwid with mangled space";
> > >  	size_t res;
> > >  
> > > -	skip();
> > > -
> > >  	will_return_int(__wrap_check_wwids_file, 1);
> > >  	will_return_int(__wrap_check_wwids_file, 1);
> > >  	res = maybe_unmangle_wwid(wwid_buf, wwid);
> > > @@ -272,8 +270,6 @@ static void test_wwid_unmangle_06(void **state)
> > >  	const char *const expected = "wwid with\\mangled
> > > backslash";
> > >  	size_t res;
> > >  
> > > -	skip();
> > > -
> > >  	will_return_int(__wrap_check_wwids_file, 1);
> > >  	will_return_int(__wrap_check_wwids_file, 1);
> > >  	res = maybe_unmangle_wwid(wwid_buf, wwid);
> > > @@ -767,7 +763,7 @@ static void test_mangle_hex_01(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x3bY", "X;Y" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* \xHH sequences encoding a UTF-8 character */
> > > @@ -781,7 +777,7 @@ static void test_mangle_hex_02(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\xe2\\x86\\x92Y",
> > > "X→Y" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* \xHH sequence encoding an unprintable character */
> > > @@ -795,7 +791,7 @@ static void test_mangle_hex_03(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x09Y", "X_Y" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* \xHH sequence that has been mangled several times */
> > > @@ -809,8 +805,7 @@ static void test_mangle_hex_04(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x5cx5cx3bY",
> > > "X;Y" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(NO_MANGLE) | SKIP(SG_INQ_MANGLE)
> > > |
> > > -				    SKIP(SCSI_ID_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* illegal ASCII and UTF-8 characters */
> > > @@ -838,7 +833,7 @@ static void test_mangle_combo_02(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X_Y\\x3bZ", "X_Y;Z"
> > > },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* illegal ASCII character after \xHH sequence */
> > > @@ -852,7 +847,7 @@ static void test_mangle_combo_03(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x3bY_Z", "X;Y_Z"
> > > },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* UTF-8 character before \xHH sequence */
> > > @@ -866,7 +861,7 @@ static void test_mangle_combo_04(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X→Y\\x3bZ", "X→Y;Z"
> > > },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* UTF-8 character after \xHH sequence */
> > > @@ -880,7 +875,7 @@ static void test_mangle_combo_05(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x3bY→Z", "X;Y→Z"
> > > },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* illegal ASCII, UTF-8 character, and \xHH sequence */
> > > @@ -894,7 +889,7 @@ static void test_mangle_combo_06(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X→Y_Z\\x3b",
> > > "X→Y_Z;" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  /* \xHH sequence, UTF-8 character, and illegal ASCII */
> > > @@ -908,7 +903,7 @@ static void test_mangle_combo_07(void **state)
> > >  			[SCSI_ID_MANGLE] = { "X\\x3bY→Z_",
> > > "X;Y→Z_" },
> > >  		}
> > >  	};
> > > -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > > +	run_mangle_test(&t, 0);
> > >  }
> > >  
> > >  static int test_wwid_mangle_unmangle(void)
> > > -- 
> > > 2.56.1
> > > 
> 
> -- 
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

